import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/enquiry.dart';
import '../domain/enquiry_failure.dart';
import '../domain/activity_log.dart';
import '../infrastructure/firestore_enquiry_repo.dart';
import '../infrastructure/activity_log_repo.dart';
import '../../auth/application/auth_controller.dart';
import '../../notifications/infrastructure/notification_repo.dart';

part 'enquiry_controller.g.dart';
part 'enquiry_controller.freezed.dart';

@riverpod
class EnquiryController extends _$EnquiryController {
  @override
  EnquiryState build() {
    return const EnquiryState.idle();
  }

  Future<void> createEnquiry(Enquiry enquiry) async {
    print('EnquiryController.createEnquiry called!'); // Debug print
    state = const EnquiryState.submitting();

    try {
      final repo = ref.read(firestoreEnquiryRepoProvider);
      final activityRepo = ref.read(activityLogRepoProvider);
      final authState = ref.read(authControllerProvider);
      
      if (authState == null) {
        state = const EnquiryState.failure(EnquiryFailure.permissionDenied());
        return;
      }

      final enquiryWithUser = enquiry.copyWith(
        createdBy: authState.id,
        createdByName: authState.displayName ?? authState.email,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final createdEnquiry = await repo.createEnquiry(enquiryWithUser);
      
      // Log activity
      await activityRepo.logActivity(
        enquiryId: createdEnquiry.id,
        action: const ActivityLogAction.created(),
        actorId: authState.id,
        actorName: authState.displayName ?? authState.email,
      );

      // Send notification to admins
      final notificationRepo = ref.read(notificationRepoProvider);
      await notificationRepo.sendNewEnquiryNotification(
        enquiryId: createdEnquiry.id,
        enquiryTitle: createdEnquiry.customerName,
        customerName: createdEnquiry.customerName,
        adminIds: [authState.id], // TODO: Get actual admin IDs
      );

      state = const EnquiryState.success();
    } on EnquiryFailure catch (failure) {
      state = EnquiryState.failure(failure);
    } catch (e) {
      state = EnquiryState.failure(EnquiryFailure.unknown('Failed to create enquiry: $e'));
    }
  }

  Future<void> updateEnquiry(Enquiry enquiry) async {
    state = const EnquiryState.submitting();

    try {
      final repo = ref.read(firestoreEnquiryRepoProvider);
      final activityRepo = ref.read(activityLogRepoProvider);
      final authState = ref.read(authControllerProvider);
      
      if (authState == null) {
        state = const EnquiryState.failure(EnquiryFailure.permissionDenied());
        return;
      }

      final updatedEnquiry = enquiry.copyWith(updatedAt: DateTime.now());
      await repo.updateEnquiry(updatedEnquiry);
      
      // Log activity
      await activityRepo.logActivity(
        enquiryId: enquiry.id,
        action: const ActivityLogAction.updated(),
        actorId: authState.id,
        actorName: authState.displayName ?? authState.email,
      );

      state = const EnquiryState.success();
    } on EnquiryFailure catch (failure) {
      state = EnquiryState.failure(failure);
    } catch (e) {
      state = EnquiryState.failure(EnquiryFailure.unknown('Failed to update enquiry: $e'));
    }
  }

  Future<void> deleteEnquiry(String id) async {
    state = const EnquiryState.submitting();

    try {
      final repo = ref.read(firestoreEnquiryRepoProvider);
      await repo.deleteEnquiry(id);
      state = const EnquiryState.success();
    } on EnquiryFailure catch (failure) {
      state = EnquiryState.failure(failure);
    } catch (e) {
      state = EnquiryState.failure(EnquiryFailure.unknown('Failed to delete enquiry: $e'));
    }
  }

  Future<void> assignEnquiry(String enquiryId, String userId, String userName) async {
    state = const EnquiryState.submitting();

    try {
      final repo = ref.read(firestoreEnquiryRepoProvider);
      final activityRepo = ref.read(activityLogRepoProvider);
      final authState = ref.read(authControllerProvider);
      
      if (authState == null) {
        state = const EnquiryState.failure(EnquiryFailure.permissionDenied());
        return;
      }

      await repo.assignEnquiry(enquiryId, userId, userName);
      
      // Log activity
      await activityRepo.logActivity(
        enquiryId: enquiryId,
        action: ActivityLogAction.assigned(userName),
        actorId: authState.id,
        actorName: authState.displayName ?? authState.email,
      );

      // Send notification to assignee
      final notificationRepo = ref.read(notificationRepoProvider);
      await notificationRepo.sendAssignmentNotification(
        assigneeId: userId,
        enquiryId: enquiryId,
        enquiryTitle: 'Enquiry ${enquiryId.substring(0, 8)}', // TODO: Get actual title
        assignerName: authState.displayName ?? authState.email,
      );

      state = const EnquiryState.success();
    } on EnquiryFailure catch (failure) {
      state = EnquiryState.failure(failure);
    } catch (e) {
      state = EnquiryState.failure(EnquiryFailure.unknown('Failed to assign enquiry: $e'));
    }
  }

  Future<void> unassignEnquiry(String enquiryId) async {
    state = const EnquiryState.submitting();

    try {
      final repo = ref.read(firestoreEnquiryRepoProvider);
      final activityRepo = ref.read(activityLogRepoProvider);
      final authState = ref.read(authControllerProvider);
      
      if (authState == null) {
        state = const EnquiryState.failure(EnquiryFailure.permissionDenied());
        return;
      }

      // Get current enquiry to get assignee name
      final enquiry = await repo.getEnquiry(enquiryId);
      final previousAssigneeName = enquiry?.assignedToName ?? 'Unknown';

      await repo.unassignEnquiry(enquiryId);
      
      // Log activity
      await activityRepo.logActivity(
        enquiryId: enquiryId,
        action: ActivityLogAction.unassigned(previousAssigneeName),
        actorId: authState.id,
        actorName: authState.displayName ?? authState.email,
      );

      state = const EnquiryState.success();
    } on EnquiryFailure catch (failure) {
      state = EnquiryState.failure(failure);
    } catch (e) {
      state = EnquiryState.failure(EnquiryFailure.unknown('Failed to unassign enquiry: $e'));
    }
  }

  Future<void> updateStatus(String enquiryId, String status) async {
    state = const EnquiryState.submitting();

    try {
      final repo = ref.read(firestoreEnquiryRepoProvider);
      final activityRepo = ref.read(activityLogRepoProvider);
      final authState = ref.read(authControllerProvider);
      
      if (authState == null) {
        state = const EnquiryState.failure(EnquiryFailure.permissionDenied());
        return;
      }

      // Get current enquiry to get old status
      final enquiry = await repo.getEnquiry(enquiryId);
      final oldStatus = enquiry?.status ?? 'unknown';

      await repo.updateEnquiryStatus(enquiryId, status);
      
      // Log activity
      await activityRepo.logActivity(
        enquiryId: enquiryId,
        action: ActivityLogAction.statusChanged(oldStatus, status),
        actorId: authState.id,
        actorName: authState.displayName ?? authState.email,
      );

      // Send notification to relevant users
      final notificationRepo = ref.read(notificationRepoProvider);
      await notificationRepo.sendStatusChangeNotification(
        enquiryId: enquiryId,
        enquiryTitle: 'Enquiry ${enquiryId.substring(0, 8)}', // TODO: Get actual title
        oldStatus: oldStatus,
        newStatus: status,
        changerName: authState.displayName ?? authState.email,
        recipientIds: [authState.id], // TODO: Get actual recipient IDs
      );

      state = const EnquiryState.success();
    } on EnquiryFailure catch (failure) {
      state = EnquiryState.failure(failure);
    } catch (e) {
      state = EnquiryState.failure(EnquiryFailure.unknown('Failed to update status: $e'));
    }
  }

  void reset() {
    state = const EnquiryState.idle();
  }
}

@riverpod
Stream<List<Enquiry>> allEnquiries(AllEnquiriesRef ref) {
  final repo = ref.watch(firestoreEnquiryRepoProvider);
  return repo.getAllEnquiries();
}

@riverpod
Stream<List<Enquiry>> userEnquiries(UserEnquiriesRef ref) {
  final repo = ref.watch(firestoreEnquiryRepoProvider);
  final authState = ref.watch(authControllerProvider);
  
  if (authState == null) {
    return Stream.value([]);
  }
  
  return repo.getEnquiriesByUser(authState.id);
}

@riverpod
Stream<List<Enquiry>> assignedEnquiries(AssignedEnquiriesRef ref) {
  final repo = ref.watch(firestoreEnquiryRepoProvider);
  final authState = ref.watch(authControllerProvider);
  
  if (authState == null) {
    return Stream.value([]);
  }
  
  return repo.getAssignedEnquiries(authState.id);
}

@riverpod
Stream<List<Enquiry>> enquiriesByStatus(EnquiriesByStatusRef ref, String status) {
  final repo = ref.watch(firestoreEnquiryRepoProvider);
  return repo.getEnquiriesByStatus(status);
}

@riverpod
Future<Enquiry?> enquiryById(EnquiryByIdRef ref, String id) async {
  final repo = ref.watch(firestoreEnquiryRepoProvider);
  return await repo.getEnquiry(id);
}

@riverpod
Stream<List<ActivityLog>> activityLogs(ActivityLogsRef ref, String enquiryId) {
  final repo = ref.watch(activityLogRepoProvider);
  return repo.getActivityLogs(enquiryId);
}

@freezed
class EnquiryState with _$EnquiryState {
  const factory EnquiryState.idle() = _Idle;
  const factory EnquiryState.submitting() = _Submitting;
  const factory EnquiryState.success() = _Success;
  const factory EnquiryState.failure(EnquiryFailure failure) = _Failure;

  const EnquiryState._();

  bool get isIdle => this is _Idle;
  bool get isSubmitting => this is _Submitting;
  bool get isSuccess => this is _Success;
  bool get isFailure => this is _Failure;

  EnquiryFailure? get failure => whenOrNull(failure: (failure) => failure);
}
