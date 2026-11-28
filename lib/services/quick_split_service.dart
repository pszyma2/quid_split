import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/quick_split_bill.dart';

typedef SavedBillList = List<SavedQuickBill>;
typedef StringSet = Set<String>;

class QuickSplitService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get _currentUid => _auth.currentUser?.uid;

  CollectionReference _billsCollection(String uid) {
    return _firestore.collection('users').doc(uid).collection('quick_splits');
  }

  Stream<SavedBillList> watchSavedBills() {
    final uid = _currentUid;
    if (uid == null || uid.isEmpty) {
      return Stream.value(<SavedQuickBill>[]);
    }

    return _billsCollection(uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(SavedQuickBill.fromFirestore)
              .toList(),
        );
  }

  Stream<StringSet> watchLivePaidPeople(String liveSessionCode) {
    return _firestore
        .collection('live_bills')
        .doc(liveSessionCode)
        .snapshots()
        .map((doc) {
      final data = doc.data();
      if (data == null) return <String>{};
      final rawPaid = data['paidPeople'] as List<dynamic>? ?? [];
      return rawPaid.map((e) => e.toString()).toSet();
    });
  }

  Future<String> saveNewBill(SavedQuickBill bill) async {
    final uid = _currentUid;
    if (uid == null || uid.isEmpty) {
      throw Exception('User session not found. Please log in again.');
    }

    final docRef = await _billsCollection(uid).add(
      bill.toFirestoreMap(isNew: true),
    );
    return docRef.id;
  }

  Future<void> updateBill(SavedQuickBill bill) async {
    final uid = _currentUid;
    if (uid == null || uid.isEmpty) {
      throw Exception('User session not found. Please log in again.');
    }

    await _billsCollection(uid).doc(bill.id).update(
      bill.toFirestoreMap(isNew: false),
    );
  }

  Future<void> updatePaidPeople(
    String billId,
    StringSet paidPeople, {
    String? liveSessionCode,
  }) async {
    final uid = _currentUid;
    if (uid == null || uid.isEmpty) {
      throw Exception('User session not found. Please log in again.');
    }

    final paidList = paidPeople.toList();

    await _billsCollection(uid).doc(billId).update({
      'paidPeople': paidList,
      'updatedAt': FieldValue.serverTimestamp(),
    });

    if (liveSessionCode != null && liveSessionCode.isNotEmpty) {
      try {
        await _firestore.collection('live_bills').doc(liveSessionCode).set(
          {
            'paidPeople': paidList,
            'updatedAt': FieldValue.serverTimestamp(),
          },
          SetOptions(merge: true),
        );
      } catch (_) {}
    }
  }

  Future<void> renameBill(String billId, String newTitle) async {
    final uid = _currentUid;
    if (uid == null || uid.isEmpty) {
      throw Exception('User session not found. Please log in again.');
    }

    await _billsCollection(uid).doc(billId).update({
      'title': newTitle,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteBill(String billId) async {
    final uid = _currentUid;
    if (uid == null || uid.isEmpty) {
      throw Exception('User session not found. Please log in again.');
    }

    await _billsCollection(uid).doc(billId).delete();
  }
}