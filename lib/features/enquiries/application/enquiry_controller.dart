import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/enquiry.dart';
import '../domain/enquiry_failure.dart';
import '../infrastructure/firestore_enquiry_repo.dart';
import '../../auth/application/auth_controller.dart';

part 'enquiry_controller.g.dart';
part 'enquiry_controller.freezed.dart';

@riverpod
class EnquiryController extends _$EnquiryController {
  @override
  EnquiryState build() {
    return const EnquiryState.idle();
  }

  Future<void> createEnquiry(Enquiry enquiry) async {
    state = const EnquiryState.submitting();

    try {
      final repo = ref.read(firestoreEnquiryRepoProvider);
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

      await repo.createEnquiry(enquiryWithUser);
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
      final updatedEnquiry = enquiry.copyWith(updatedAt: DateTime.now());
      await repo.updateEnquiry(updatedEnquiry);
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
      await repo.assignEnquiry(enquiryId, userId, userName);
      state = const EnquiryState.success();
    } on EnquiryFailure catch (failure) {
      state = EnquiryState.failure(failure);
    } catch (e) {
      state = EnquiryState.failure(EnquiryFailure.unknown('Failed to assign enquiry: $e'));
    }
  }

  Future<void> updateStatus(String enquiryId, String status) async {
    state = const EnquiryState.submitting();

    try {
      final repo = ref.read(firestoreEnquiryRepoProvider);
      await repo.updateEnquiryStatus(enquiryId, status);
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
