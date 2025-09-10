import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/activity_log.dart';

part 'activity_log_repo.g.dart';

@riverpod
ActivityLogRepo activityLogRepo(ActivityLogRepoRef ref) {
  return ActivityLogRepo(FirebaseFirestore.instance);
}

class ActivityLogRepo {
  final FirebaseFirestore _firestore;

  ActivityLogRepo(this._firestore);

  CollectionReference<Map<String, dynamic>> get _activityLogsCollection =>
      _firestore.collection('activityLogs');

  Future<void> logActivity({
    required String enquiryId,
    required ActivityLogAction action,
    required String actorId,
    required String actorName,
  }) async {
    try {
      final activityLog = ActivityLog(
        id: '', // Will be set by Firestore
        enquiryId: enquiryId,
        action: action.action,
        description: action.description,
        actorId: actorId,
        actorName: actorName,
        timestamp: DateTime.now(),
        metadata: action.metadata,
      );

      await _activityLogsCollection.add(activityLog.toJson());
    } catch (e) {
      // Log error but don't throw to avoid breaking the main operation
      print('Failed to log activity: $e');
    }
  }

  Stream<List<ActivityLog>> getActivityLogs(String enquiryId) {
    return _activityLogsCollection
        .where('enquiryId', isEqualTo: enquiryId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ActivityLog.fromJson(doc.data()..['id'] = doc.id))
            .toList());
  }

  Future<List<ActivityLog>> getActivityLogsSync(String enquiryId) async {
    try {
      final snapshot = await _activityLogsCollection
          .where('enquiryId', isEqualTo: enquiryId)
          .orderBy('timestamp', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => ActivityLog.fromJson(doc.data()..['id'] = doc.id))
          .toList();
    } catch (e) {
      print('Failed to get activity logs: $e');
      return [];
    }
  }
}
