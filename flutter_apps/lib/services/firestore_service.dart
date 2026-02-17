import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // -----------------------------
  // USERS (Bachelors)
  // -----------------------------

  Future<void> addUser(String uid, Map<String, dynamic> data) async {
    await _db.collection('users').doc(uid).set({
      ...data,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<DocumentSnapshot> getUser(String uid) {
    return _db.collection('users').doc(uid).snapshots();
  }

  Future<void> updateUser(String uid, Map<String, dynamic> data) async {
    await _db.collection('users').doc(uid).update(data);
  }

  Future<void> deleteUser(String uid) async {
    await _db.collection('users').doc(uid).delete();
  }

  // -----------------------------
  // OWNERS
  // -----------------------------

  Future<void> addOwner(String uid, Map<String, dynamic> data) async {
    await _db.collection('owners').doc(uid).set({
      ...data,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<DocumentSnapshot> getOwner(String uid) {
    return _db.collection('owners').doc(uid).snapshots();
  }

  // -----------------------------
  // PROPERTIES
  // -----------------------------

  Future<void> addProperty(Map<String, dynamic> data) async {
    await _db.collection('properties').add({
      ...data,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getAllProperties() {
    return _db
        .collection('properties')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> updateProperty(String propertyId, Map<String, dynamic> data) async {
    await _db.collection('properties').doc(propertyId).update(data);
  }

  Future<void> deleteProperty(String propertyId) async {
    await _db.collection('properties').doc(propertyId).delete();
  }
}
