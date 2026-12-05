import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/service_item.dart';

class FirestoreService {
  final CollectionReference<Map<String, dynamic>> _servicesRef =
      FirebaseFirestore.instance.collection('services');

  /// READ: Real-time stream of all boutique services ordered newest-first
  Stream<List<ServiceItem>> watchServices() {
    return _servicesRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ServiceItem.fromFirestore(doc))
              .toList(),
        );
  }

  /// CREATE: Save a new service document into Firestore
  Future<void> addService({
    required String title,
    required String description,
    required String iconKey,
  }) async {
    final userEmail = FirebaseAuth.instance.currentUser?.email ?? '';
    await _servicesRef.add({
      'title': title.trim(),
      'description': description.trim(),
      'icon': iconKey,
      'createdBy': userEmail,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// UPDATE: Edit an existing service document by its Firestore ID
  Future<void> updateService({
    required String id,
    required String title,
    required String description,
    required String iconKey,
  }) async {
    await _servicesRef.doc(id).update({
      'title': title.trim(),
      'description': description.trim(),
      'icon': iconKey,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// DELETE: Permanently remove a service document by its Firestore ID
  Future<void> deleteService(String id) async {
    await _servicesRef.doc(id).delete();
  }
}
