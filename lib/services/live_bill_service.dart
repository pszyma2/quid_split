import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/live_bill_session.dart';
import 'region_service.dart';

class LiveBillService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Random _random = Random.secure();

  static const String _collectionName = 'live_bills';
  static const String _codeChars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  
  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection(_collectionName);

  String _generateRawCode() {
    final buffer = StringBuffer();
    for (int i = 0; i < 6; i++) {
      buffer.write(_codeChars[_random.nextInt(_codeChars.length)]);
    }
    return buffer.toString();
  }

  Future<String> _generateUniqueCode() async {
    for (int attempt = 0; attempt < 10; attempt++) {
      final candidate = _generateRawCode();
      final doc = await _collection.doc(candidate).get();
      if (!doc.exists) {
        return candidate;
      }
    }
    throw Exception('Could not generate a unique table code. Try again.');
  }

  Future<String> createSession({
    required String title,
    String? currencyCode,
    String? regionCode,
    required String hostName,
    required String hostSortCode,
    required String hostAccountNumber,
    String hostBlikPhone = '',
    String hostPlAccountNumber = '',
    String hostIban = '',
    String hostIbanName = '',
    required String hostPaymentLink,
    required List<String> people,
    required List<LiveBillItem> items,
    required double tipPercent,
    required bool useCustomTipAmount,
    required double customTipAmount,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid.isEmpty) {
      throw Exception('User session not initialized.');
    }

    final String code = await _generateUniqueCode();
    final DateTime now = DateTime.now();

    final List<String> normalizedPeople = people
        .map((p) => p == 'You' ? hostName : p)
        .toSet()
        .toList();

    if (!normalizedPeople.contains(hostName)) {
      normalizedPeople.insert(0, hostName);
    }

    final List<LiveBillItem> normalizedItems = items.map((item) {
      final mappedAssignees = item.assignedTo
          .map((p) => p == 'You' ? hostName : p)
          .toSet()
          .toList();
      final String payer =
          item.paidBy.isEmpty || item.paidBy == 'You' ? hostName : item.paidBy;
      return item.copyWith(
        assignedTo: mappedAssignees,
        paidBy: payer,
      );
    }).toList();

    final session = LiveBillSession(
      code: code,
      title: title,
      currencyCode: currencyCode ?? RegionService.instance.currencyCode,
      regionCode: regionCode ?? RegionService.instance.appSuffix,
      hostUid: uid,
      hostName: hostName,
      hostSortCode: hostSortCode,
      hostAccountNumber: hostAccountNumber,
      hostBlikPhone: hostBlikPhone,
      hostPlAccountNumber: hostPlAccountNumber,
      hostIban: hostIban,
      hostIbanName: hostIbanName,
      hostPaymentLink: hostPaymentLink,
      people: normalizedPeople,
      settledTransferKeys: const [],
      items: normalizedItems,
      tipPercent: tipPercent,
      useCustomTipAmount: useCustomTipAmount,
      customTipAmount: customTipAmount,
      receiptCount: 1,
      isClosed: false,
      createdAt: now,
      expiresAt: now.add(const Duration(hours: 24)),
    );

    await _collection.doc(code).set(session.toMap());
    return code;
  }

  Stream<LiveBillSession?> watchSession(String code) {
    final cleanCode = code.trim().toUpperCase();
    return _collection.doc(cleanCode).snapshots().map((doc) {
      if (!doc.exists) return null;
      return LiveBillSession.fromDocument(doc);
    });
  }

  Future<LiveBillSession> joinSession({
    required String code,
    required String personName,
  }) async {
    final cleanCode = code.trim().toUpperCase();
    final cleanName = personName.trim();
    if (cleanCode.isEmpty || cleanName.isEmpty) {
      throw Exception('Table code and your name are required.');
    }

    final docRef = _collection.doc(cleanCode);

    return _firestore.runTransaction<LiveBillSession>((transaction) async {
      final snapshot = await transaction.get(docRef);
      if (!snapshot.exists) {
        throw Exception('Table code "$cleanCode" not found.');
      }

      final session = LiveBillSession.fromDocument(snapshot);
      if (session.isClosed) {
        throw Exception('This live bill session has already been closed.');
      }

      final updatedPeople = List<String>.from(session.people);
      if (!updatedPeople.contains(cleanName)) {
        updatedPeople.add(cleanName);
        transaction.update(docRef, {'people': updatedPeople});
      }

      return LiveBillSession(
        code: session.code,
        title: session.title,
        currencyCode: session.currencyCode,
        regionCode: session.regionCode,
        hostUid: session.hostUid,
        hostName: session.hostName,
        hostSortCode: session.hostSortCode,
        hostAccountNumber: session.hostAccountNumber,
        hostBlikPhone: session.hostBlikPhone,
        hostPlAccountNumber: session.hostPlAccountNumber,
        hostIban: session.hostIban,
        hostIbanName: session.hostIbanName,
        hostPaymentLink: session.hostPaymentLink,
        people: updatedPeople,
        settledTransferKeys: session.settledTransferKeys,
        items: session.items,
        tipPercent: session.tipPercent,
        useCustomTipAmount: session.useCustomTipAmount,
        customTipAmount: session.customTipAmount,
        receiptCount: session.receiptCount,
        isClosed: session.isClosed,
        createdAt: session.createdAt,
        expiresAt: session.expiresAt,
      );
    });
  }

  Future<void> updateCurrency({
    required String code,
    required String currencyCode,
  }) async {
    final docRef = _collection.doc(code.trim().toUpperCase());
    await docRef.update({'currencyCode': currencyCode.toUpperCase()});
  }

  Future<void> toggleItemAssignment({
    required String code,
    required String itemId,
    required String personName,
  }) async {
    final docRef = _collection.doc(code.trim().toUpperCase());

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);
      if (!snapshot.exists) return;

      final session = LiveBillSession.fromDocument(snapshot);
      if (session.isClosed) return;

      final updatedItems = session.items.map((item) {
        if (item.id != itemId) return item;
        final updatedAssignees = List<String>.from(item.assignedTo);
        if (updatedAssignees.contains(personName)) {
          updatedAssignees.remove(personName);
        } else {
          updatedAssignees.add(personName);
        }
        return item.copyWith(assignedTo: updatedAssignees);
      }).toList();

      transaction.update(docRef, {
        'items': updatedItems.map((e) => e.toMap()).toList(),
      });
    });
  }

  Future<void> assignItemToAll({
    required String code,
    required String itemId,
    required bool selectAll,
  }) async {
    final docRef = _collection.doc(code.trim().toUpperCase());

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);
      if (!snapshot.exists) return;

      final session = LiveBillSession.fromDocument(snapshot);
      if (session.isClosed) return;

      final updatedItems = session.items.map((item) {
        if (item.id != itemId) return item;
        return item.copyWith(
          assignedTo: selectAll ? List<String>.from(session.people) : <String>[],
        );
      }).toList();

      transaction.update(docRef, {
        'items': updatedItems.map((e) => e.toMap()).toList(),
      });
    });
  }

  Future<void> appendReceiptItems({
    required String code,
    required List<LiveBillItem> newItems,
    required String paidBy,
    double? additionalServiceCharge,
  }) async {
    final docRef = _collection.doc(code.trim().toUpperCase());

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);
      if (!snapshot.exists) return;

      final session = LiveBillSession.fromDocument(snapshot);
      if (session.isClosed) return;

      final int nextReceiptNumber = session.receiptCount + 1;
      final String label = 'Receipt $nextReceiptNumber';
      final String cleanPayer = paidBy.trim().isNotEmpty ? paidBy.trim() : session.hostName;

      final List<String> updatedPeople = List<String>.from(session.people);
      if (!updatedPeople.contains(cleanPayer)) {
        updatedPeople.add(cleanPayer);
      }

      final List<LiveBillItem> taggedNewItems = newItems
          .map((item) => item.copyWith(receiptLabel: label, paidBy: cleanPayer))
          .toList();

      final List<LiveBillItem> combinedItems = [
        ...session.items,
        ...taggedNewItems,
      ];

      final Map<String, dynamic> updates = {
        'people': updatedPeople,
        'items': combinedItems.map((e) => e.toMap()).toList(),
        'receiptCount': nextReceiptNumber,
      };

      if (additionalServiceCharge != null && additionalServiceCharge > 0) {
        updates['useCustomTipAmount'] = true;
        updates['customTipAmount'] =
            (session.useCustomTipAmount ? session.customTipAmount : 0.0) +
                additionalServiceCharge;
        updates['tipPercent'] = 0.0;
      }

      transaction.update(docRef, updates);
    });
  }

  Future<void> addOrUpdateItem({
    required String code,
    required LiveBillItem item,
  }) async {
    final docRef = _collection.doc(code.trim().toUpperCase());

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);
      if (!snapshot.exists) return;

      final session = LiveBillSession.fromDocument(snapshot);
      if (session.isClosed) return;

      final String cleanPayer =
          item.paidBy.trim().isNotEmpty ? item.paidBy.trim() : session.hostName;
      final LiveBillItem normalizedItem = item.copyWith(paidBy: cleanPayer);

      final List<String> updatedPeople = List<String>.from(session.people);
      if (!updatedPeople.contains(cleanPayer)) {
        updatedPeople.add(cleanPayer);
      }

      final List<LiveBillItem> updatedItems = List<LiveBillItem>.from(session.items);
      final int existingIndex = updatedItems.indexWhere((i) => i.id == normalizedItem.id);

      if (existingIndex >= 0) {
        updatedItems[existingIndex] = normalizedItem;
      } else {
        updatedItems.add(normalizedItem);
      }

      transaction.update(docRef, {
        'people': updatedPeople,
        'items': updatedItems.map((e) => e.toMap()).toList(),
      });
    });
  }

  Future<void> deleteItem({
    required String code,
    required String itemId,
  }) async {
    final docRef = _collection.doc(code.trim().toUpperCase());

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);
      if (!snapshot.exists) return;

      final session = LiveBillSession.fromDocument(snapshot);
      if (session.isClosed) return;

      final updatedItems = session.items.where((i) => i.id != itemId).toList();
      transaction.update(docRef, {
        'items': updatedItems.map((e) => e.toMap()).toList(),
      });
    });
  }

  Future<void> updateTip({
    required String code,
    required double tipPercent,
    required bool useCustomTipAmount,
    required double customTipAmount,
  }) async {
    final docRef = _collection.doc(code.trim().toUpperCase());
    await docRef.update({
      'tipPercent': tipPercent,
      'useCustomTipAmount': useCustomTipAmount,
      'customTipAmount': customTipAmount,
    });
  }

  Future<void> toggleTransferSettled({
    required String code,
    required String transferKey,
    required bool isSettled,
  }) async {
    final docRef = _collection.doc(code.trim().toUpperCase());

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);
      if (!snapshot.exists) return;

      final session = LiveBillSession.fromDocument(snapshot);
      final updatedSettled = List<String>.from(session.settledTransferKeys);

      if (isSettled && !updatedSettled.contains(transferKey)) {
        updatedSettled.add(transferKey);
      } else if (!isSettled) {
        updatedSettled.remove(transferKey);
      }

      transaction.update(docRef, {'settledTransferKeys': updatedSettled});
    });
  }

  Future<void> closeSession(String code) async {
    final docRef = _collection.doc(code.trim().toUpperCase());
    await docRef.update({'isClosed': true});
  }
}