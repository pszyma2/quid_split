import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/quick_split_bill.dart';

class QuickSplitService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get _currentUid => _auth.currentUser?.uid;

  CollectionReference _billsCollection(String uid) {
    return _firestore.collection('users').doc(uid).collection('quick_splits');
  }

  Stream<List<SavedQuickBill>> watchSavedBills() {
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

  Future<void> updatePaidPeople(String billId, Set<String> paidPeople) async {
    final uid = _currentUid;
    if (uid == null || uid.isEmpty) {
      throw Exception('User session not found. Please log in again.');
    }

    await _billsCollection(uid).doc(billId).update({
      'paidPeople': paidPeople.toList(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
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