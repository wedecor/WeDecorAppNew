import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/enquiry.dart';
import '../domain/enquiry_failure.dart';

part 'firestore_enquiry_repo.g.dart';

@riverpod
FirestoreEnquiryRepo firestoreEnquiryRepo(FirestoreEnquiryRepoRef ref) {
  return FirestoreEnquiryRepo(FirebaseFirestore.instance);
}

class FirestoreEnquiryRepo {
  final FirebaseFirestore _firestore;

  FirestoreEnquiryRepo(this._firestore);

  CollectionReference<Map<String, dynamic>> get _enquiriesCollection =>
      _firestore.collection('enquiries');

  Future<Enquiry> createEnquiry(Enquiry enquiry) async {
    try {
      final docRef = await _enquiriesCollection.add(enquiry.toJson());
      return enquiry.copyWith(id: docRef.id);
    } catch (e) {
      throw EnquiryFailure.unknown('Failed to create enquiry: $e');
    }
  }

  Future<Enquiry> updateEnquiry(Enquiry enquiry) async {
    try {
      await _enquiriesCollection.doc(enquiry.id).update(enquiry.toJson());
      return enquiry;
    } catch (e) {
      throw EnquiryFailure.unknown('Failed to update enquiry: $e');
    }
  }

  Future<void> deleteEnquiry(String id) async {
    try {
      await _enquiriesCollection.doc(id).delete();
    } catch (e) {
      throw EnquiryFailure.unknown('Failed to delete enquiry: $e');
    }
  }

  Future<Enquiry?> getEnquiry(String id) async {
    try {
      final doc = await _enquiriesCollection.doc(id).get();
      if (!doc.exists) {
        return null;
      }
      return Enquiry.fromJson(doc.data()!..['id'] = doc.id);
    } catch (e) {
      throw EnquiryFailure.unknown('Failed to get enquiry: $e');
    }
  }

  Stream<List<Enquiry>> getAllEnquiries() {
    return _enquiriesCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Enquiry.fromJson(doc.data()..['id'] = doc.id))
            .toList());
  }

  Stream<List<Enquiry>> getEnquiriesByUser(String userId) {
    return _enquiriesCollection
        .where('createdBy', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Enquiry.fromJson(doc.data()..['id'] = doc.id))
            .toList());
  }

  Stream<List<Enquiry>> getAssignedEnquiries(String userId) {
    return _enquiriesCollection
        .where('assignedTo', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Enquiry.fromJson(doc.data()..['id'] = doc.id))
            .toList());
  }

  Stream<List<Enquiry>> getEnquiriesByStatus(String status) {
    return _enquiriesCollection
        .where('status', isEqualTo: status)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Enquiry.fromJson(doc.data()..['id'] = doc.id))
            .toList());
  }

  Future<void> assignEnquiry(String enquiryId, String userId, String userName) async {
    try {
      await _enquiriesCollection.doc(enquiryId).update({
        'assignedTo': userId,
        'assignedToName': userName,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw EnquiryFailure.unknown('Failed to assign enquiry: $e');
    }
  }

  Future<void> unassignEnquiry(String enquiryId) async {
    try {
      await _enquiriesCollection.doc(enquiryId).update({
        'assignedTo': FieldValue.delete(),
        'assignedToName': FieldValue.delete(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw EnquiryFailure.unknown('Failed to unassign enquiry: $e');
    }
  }

  Future<void> updateEnquiryStatus(String enquiryId, String status) async {
    try {
      await _enquiriesCollection.doc(enquiryId).update({
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw EnquiryFailure.unknown('Failed to update status: $e');
    }
  }
}
