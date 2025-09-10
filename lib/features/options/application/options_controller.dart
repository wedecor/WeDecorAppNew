import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/dropdown_option.dart';
import '../infrastructure/firestore_options_repo.dart';

part 'options_controller.g.dart';
part 'options_controller.freezed.dart';

@riverpod
class OptionsController extends _$OptionsController {
  @override
  OptionsState build() {
    return const OptionsState.idle();
  }

  Future<void> initializeDefaults() async {
    state = const OptionsState.loading();

    try {
      final repo = ref.read(firestoreOptionsRepoProvider);
      await repo.initializeDefaultGroups();
      state = const OptionsState.success();
    } catch (e) {
      state = OptionsState.failure('Failed to initialize defaults: $e');
    }
  }

  Future<void> saveDropdownGroup(DropdownGroup group) async {
    state = const OptionsState.loading();

    try {
      final repo = ref.read(firestoreOptionsRepoProvider);
      await repo.saveDropdownGroup(group);
      state = const OptionsState.success();
    } catch (e) {
      state = OptionsState.failure('Failed to save dropdown group: $e');
    }
  }

  Future<void> addOption(String groupId, DropdownOption option) async {
    state = const OptionsState.loading();

    try {
      final repo = ref.read(firestoreOptionsRepoProvider);
      await repo.addOption(groupId, option);
      state = const OptionsState.success();
    } catch (e) {
      state = OptionsState.failure('Failed to add option: $e');
    }
  }

  Future<void> updateOption(String groupId, DropdownOption option) async {
    state = const OptionsState.loading();

    try {
      final repo = ref.read(firestoreOptionsRepoProvider);
      await repo.updateOption(groupId, option);
      state = const OptionsState.success();
    } catch (e) {
      state = OptionsState.failure('Failed to update option: $e');
    }
  }

  Future<void> deleteOption(String groupId, String optionValue) async {
    state = const OptionsState.loading();

    try {
      final repo = ref.read(firestoreOptionsRepoProvider);
      await repo.deleteOption(groupId, optionValue);
      state = const OptionsState.success();
    } catch (e) {
      state = OptionsState.failure('Failed to delete option: $e');
    }
  }

  Future<void> reorderOptions(String groupId, List<DropdownOption> reorderedOptions) async {
    state = const OptionsState.loading();

    try {
      final repo = ref.read(firestoreOptionsRepoProvider);
      await repo.reorderOptions(groupId, reorderedOptions);
      state = const OptionsState.success();
    } catch (e) {
      state = OptionsState.failure('Failed to reorder options: $e');
    }
  }

  void reset() {
    state = const OptionsState.idle();
  }
}

// Stream providers for real-time data
@riverpod
Stream<List<DropdownGroup>> allDropdownGroups(AllDropdownGroupsRef ref) {
  final repo = ref.watch(firestoreOptionsRepoProvider);
  return repo.getAllDropdownGroups();
}

@riverpod
Future<DropdownGroup?> dropdownGroup(DropdownGroupRef ref, String groupId) async {
  final repo = ref.watch(firestoreOptionsRepoProvider);
  return await repo.getDropdownGroup(groupId);
}

@riverpod
Future<DropdownGroup?> dropdownGroupByType(DropdownGroupByTypeRef ref, DropdownGroupType type) async {
  final repo = ref.watch(firestoreOptionsRepoProvider);
  return await repo.getDropdownGroupByType(type);
}

// Convenience providers for specific dropdown types
@riverpod
Future<List<DropdownOption>> eventTypeOptions(EventTypeOptionsRef ref) async {
  final group = await ref.watch(dropdownGroupByTypeProvider(DropdownGroupType.eventTypes).future);
  return group?.activeItems ?? [];
}

@riverpod
Future<List<DropdownOption>> statusOptions(StatusOptionsRef ref) async {
  final group = await ref.watch(dropdownGroupByTypeProvider(DropdownGroupType.statuses).future);
  return group?.activeItems ?? [];
}

@riverpod
Future<List<DropdownOption>> paymentStatusOptions(PaymentStatusOptionsRef ref) async {
  final group = await ref.watch(dropdownGroupByTypeProvider(DropdownGroupType.paymentStatuses).future);
  return group?.activeItems ?? [];
}

@riverpod
Future<List<DropdownOption>> sourceOptions(SourceOptionsRef ref) async {
  final group = await ref.watch(dropdownGroupByTypeProvider(DropdownGroupType.sources).future);
  return group?.activeItems ?? [];
}

@riverpod
Future<List<DropdownOption>> locationOptions(LocationOptionsRef ref) async {
  final group = await ref.watch(dropdownGroupByTypeProvider(DropdownGroupType.locations).future);
  return group?.activeItems ?? [];
}

@freezed
class OptionsState with _$OptionsState {
  const factory OptionsState.idle() = _Idle;
  const factory OptionsState.loading() = _Loading;
  const factory OptionsState.success() = _Success;
  const factory OptionsState.failure(String message) = _Failure;

  const OptionsState._();

  bool get isIdle => this is _Idle;
  bool get isLoading => this is _Loading;
  bool get isSuccess => this is _Success;
  bool get isFailure => this is _Failure;

  String? get errorMessage => whenOrNull(failure: (message) => message);
}
