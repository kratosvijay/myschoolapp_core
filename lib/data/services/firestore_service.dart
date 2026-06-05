import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Single source of truth collection path getter
  CollectionReference<Map<String, dynamic>> _getCollection(String path) {
    return _firestore.collection(path);
  }

  // Create a document
  Future<void> createDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  }) async {
    await _getCollection(collection).doc(id).set(data);
  }

  // Update a document
  Future<void> updateDocument({
    required String collection,
    required String id,
    required Map<String, dynamic> data,
  }) async {
    await _getCollection(collection).doc(id).update(data);
  }

  // Read a document
  Future<DocumentSnapshot<Map<String, dynamic>>> getDocument({
    required String collection,
    required String id,
  }) async {
    return await _getCollection(collection).doc(id).get();
  }

  // Delete a document
  Future<void> deleteDocument({
    required String collection,
    required String id,
  }) async {
    await _getCollection(collection).doc(id).delete();
  }

  // Paginated Query
  Future<QuerySnapshot<Map<String, dynamic>>> getPaginated({
    required String collection,
    required String schoolId,
    int limit = 20,
    DocumentSnapshot? startAfterDoc,
    String? orderByField,
    bool descending = false,
    Map<String, dynamic>? whereFilters,
  }) async {
    Query<Map<String, dynamic>> query = _getCollection(collection)
        .where('schoolId', isEqualTo: schoolId);

    if (whereFilters != null) {
      whereFilters.forEach((key, value) {
        if (value != null) {
          query = query.where(key, isEqualTo: value);
        }
      });
    }

    if (orderByField != null) {
      query = query.orderBy(orderByField, descending: descending);
    }

    if (startAfterDoc != null) {
      query = query.startAfterDocument(startAfterDoc);
    }

    return await query.limit(limit).get();
  }

  // Stream of data (for live locations, chat rooms, notifications)
  Stream<QuerySnapshot<Map<String, dynamic>>> streamCollection({
    required String collection,
    required String schoolId,
    Map<String, dynamic>? whereFilters,
  }) {
    Query<Map<String, dynamic>> query = _getCollection(collection)
        .where('schoolId', isEqualTo: schoolId);

    if (whereFilters != null) {
      whereFilters.forEach((key, value) {
        if (value != null) {
          query = query.where(key, isEqualTo: value);
        }
      });
    }

    return query.snapshots();
  }

  // Stream single document (for real-time vehicle location or single chats)
  Stream<DocumentSnapshot<Map<String, dynamic>>> streamDocument({
    required String collection,
    required String id,
  }) {
    return _getCollection(collection).doc(id).snapshots();
  }
}
