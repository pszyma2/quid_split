import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String? getCurrentUserId() {
    return _auth.currentUser?.uid;
  }

  String _generateRecoveryKey() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    String key = '';
    for (int i = 0; i < 16; i++) {
      key += chars[random.nextInt(chars.length)];
    }

    String p1 = key.substring(0, 4);
    String p2 = key.substring(4, 8);
    String p3 = key.substring(8, 12);
    String p4 = key.substring(12, 16);

    return '$p1-$p2-$p3-$p4';
  }

  Future<void> registerNewUser(String displayName) async {
    UserCredential credential = await _auth.signInAnonymously();
    String uid = credential.user!.uid;
    String recoveryKey = _generateRecoveryKey();

    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'displayName': displayName,
      'recoveryKey': recoveryKey,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

 Future<Map<String, dynamic>?> findUserByRecoveryKey(String key) async {
    String cleanKey = key.replaceAll(RegExp(r'[-\s]'), '').toUpperCase();
    if (cleanKey.length != 16) return null;

    String p1 = cleanKey.substring(0, 4);
    String p2 = cleanKey.substring(4, 8);
    String p3 = cleanKey.substring(8, 12);
    String p4 = cleanKey.substring(12, 16);
    String formattedKey = '$p1-$p2-$p3-$p4';

    final querySnapshot = await _firestore
        .collection('users')
        .where('recoveryKey', isEqualTo: formattedKey)
        .limit(1)
        .get();

    if (querySnapshot.docs.isEmpty) {
      return null;
    }
    return querySnapshot.docs.first.data();
  }

  Future<void> _migrateUserSubcollection({
    required String oldUid,
    required String newUid,
    required String subcollectionName,
  }) async {
    final snapshot = await _firestore
        .collection('users')
        .doc(oldUid)
        .collection(subcollectionName)
        .get();

    if (snapshot.docs.isEmpty) return;

    WriteBatch batch = _firestore.batch();
    for (var doc in snapshot.docs) {
      final data = doc.data();
      final Map<String, dynamic> copyData = Map<String, dynamic>.from(data);

      final targetDoc = _firestore
          .collection('users')
          .doc(newUid)
          .collection(subcollectionName)
          .doc(doc.id);

      batch.set(targetDoc, copyData);
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  Future<void> restoreAccount(String recoveryKey) async {
    final oldUserData = await findUserByRecoveryKey(recoveryKey);
    if (oldUserData == null) {
      throw Exception('Invalid Recovery Key. Account not found.');
    }

    String oldUid = (oldUserData['uid'] ?? '').toString();
    String displayName = (oldUserData['displayName'] ?? 'User').toString();
    String originalKey = (oldUserData['recoveryKey'] ?? '').toString();

    UserCredential credential = await _auth.signInAnonymously();
    String newUid = credential.user!.uid;

    final Map<String, dynamic> newUserDoc = {
      'uid': newUid,
      'displayName': displayName,
      'recoveryKey': originalKey,
      'createdAt': FieldValue.serverTimestamp(),
    };

    for (final field in [
      'paymentLink',
      'paymentProvider',
      'sortCode',
      'accountNumber',
    ]) {
      if (oldUserData.containsKey(field) && oldUserData[field] != null) {
        newUserDoc[field] = oldUserData[field];
      }
    }

    await _firestore.collection('users').doc(newUid).set(newUserDoc);

    final groupsSnapshot = await _firestore
        .collection('groups')
        .where('members', arrayContains: oldUid)
        .get();

    if (groupsSnapshot.docs.isNotEmpty) {
      WriteBatch batch = _firestore.batch();
      for (var doc in groupsSnapshot.docs) {
        final data = doc.data();
        List<dynamic> members = List<dynamic>.from(data['members'] ?? []);
        members.remove(oldUid);
        if (!members.contains(newUid)) {
          members.add(newUid);
        }

        Map<String, dynamic> updates = {'members': members};

        if (data['adminId'] == oldUid) {
          updates['adminId'] = newUid;
        }

        batch.update(doc.reference, updates);
      }
      await batch.commit();
    }

    await _migrateUserSubcollection(
      oldUid: oldUid,
      newUid: newUid,
      subcollectionName: 'quick_splits',
    );

    await _migrateUserSubcollection(
      oldUid: oldUid,
      newUid: newUid,
      subcollectionName: 'friend_transfers',
    );

    await _firestore.collection('users').doc(oldUid).delete();
  }

  Future<String> getUserName(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists && doc.data() != null) {
        return doc.data()!['displayName'] ?? 'Unknown';
      }
    } catch (e) {
      debugPrint('Error fetching user name: $e');
    }
    return 'Unknown';
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user != null) {
      try {
        await _firestore.collection('users').doc(user.uid).delete();
        await user.delete();
      } catch (e) {
        throw Exception('Failed to delete account: $e');
      }
    }
  }
}