import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'debt_calculator.dart';
import 'region_service.dart';

class GroupService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String _generatePin() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return String.fromCharCodes(Iterable.generate(
        6, (_) => chars.codeUnitAt(random.nextInt(chars.length))));
  }

  Future<String> createGroup(String groupName, String adminId) async {
    final String pin = _generatePin();

    final docRef = await _firestore.collection('groups').add({
      'name': groupName,
      'pin': pin,
      'adminId': adminId,
      'members': [adminId],
      'status': 'open',
      'currencyCode': RegionService.instance.currencyCode,
      'regionCode': RegionService.instance.appSuffix,
      'createdAt': FieldValue.serverTimestamp(),
    });

    return docRef.id;
  }

  Future<void> updateGroupCurrency(String groupId, String currencyCode) async {
    await _firestore.collection('groups').doc(groupId).update({
      'currencyCode': currencyCode.toUpperCase(),
    });
  }

  Future<String> joinGroupWithPin(String pin, String userId) async {
    final querySnapshot = await _firestore
        .collection('groups')
        .where('pin', isEqualTo: pin.toUpperCase())
        .limit(1)
        .get();

    if (querySnapshot.docs.isEmpty) {
      throw Exception('Group with this PIN not found.');
    }

    final groupDoc = querySnapshot.docs.first;
    final groupData = groupDoc.data();

    if (groupData['status'] == 'closed') {
      throw Exception('This trip has already been settled and closed.');
    }

    List<dynamic> members = groupData['members'] ?? [];
    if (members.contains(userId)) {
      return groupDoc.id;
    }

    await _firestore.collection('groups').doc(groupDoc.id).update({
      'members': FieldValue.arrayUnion([userId])
    });

    return groupDoc.id;
  }

  Future<void> addGhostUserToGroup({
    required String groupId,
    required String ghostName,
    required String currentUserId,
  }) async {
    try {
      final String ghostId =
          'ghost_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(9999)}';

      await _firestore.collection('users').doc(ghostId).set({
        'uid': ghostId,
        'displayName': ghostName,
        'isGhost': true,
        'createdBy': currentUserId,
        'createdAt': FieldValue.serverTimestamp(),
      });

      await _firestore.collection('groups').doc(groupId).update({
        'members': FieldValue.arrayUnion([ghostId])
      });
    } catch (e) {
      throw Exception('Failed to add friend: $e');
    }
  }

  Future<void> settleGroup(String groupId, String currentUserId) async {
    final groupRef = _firestore.collection('groups').doc(groupId);
    final groupDoc = await groupRef.get();

    if (!groupDoc.exists) throw Exception('Group does not exist.');

    final groupData = groupDoc.data()!;
    if (groupData['adminId'] != currentUserId) {
      throw Exception('Only the administrator can close and settle the trip.');
    }
    if (groupData['status'] == 'closed') {
      throw Exception('Group is already settled.');
    }

    List<String> allMembers = List<String>.from(groupData['members'] ?? []);

    final expensesSnapshot = await groupRef.collection('expenses').get();

    Map<String, double> userTotalPayments = {};
    for (var doc in expensesSnapshot.docs) {
      final data = doc.data();
      final String paidBy = data['paidBy'];
      final double amount = (data['amount'] as num).toDouble();

      if (!allMembers.contains(paidBy)) {
        allMembers.add(paidBy);
      }

      userTotalPayments[paidBy] = (userTotalPayments[paidBy] ?? 0.0) + amount;
    }

    final transfers = DebtCalculator.calculateMinimalTransfers(
      userTotalPayments: userTotalPayments,
      allMemberIds: allMembers,
    );

    final settlementData = transfers.map((t) => {
      'fromUserId': t.fromUserId,
      'toUserId': t.toUserId,
      'amount': t.amount,
      'isPaid': false,
    }).toList();

    await groupRef.update({
      'status': 'closed',
      'settlement': settlementData,
      'settledAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> toggleDebtPaymentStatus(
    String groupId,
    String fromUserId,
    String toUserId,
    bool newStatus,
  ) async {
    final groupRef = _firestore.collection('groups').doc(groupId);

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(groupRef);
      if (!snapshot.exists) throw Exception('Group not found');

      final data = snapshot.data()!;
      List<dynamic> settlements = data['settlement'] ?? [];

      final updatedSettlements = settlements.map((s) {
        if (s['fromUserId'] == fromUserId && s['toUserId'] == toUserId) {
          return {
            'fromUserId': s['fromUserId'],
            'toUserId': s['toUserId'],
            'amount': s['amount'],
            'isPaid': newStatus,
          };
        }
        return s;
      }).toList();

      transaction.update(groupRef, {'settlement': updatedSettlements});
    });
  }
}