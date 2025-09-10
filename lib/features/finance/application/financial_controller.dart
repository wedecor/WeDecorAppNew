import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/financial_data.dart';
import '../infrastructure/financial_repo.dart';
import '../../auth/application/auth_controller.dart';

part 'financial_controller.g.dart';
part 'financial_controller.freezed.dart';

@riverpod
class FinancialController extends _$FinancialController {
  @override
  FinancialState build() {
    return const FinancialState.idle();
  }

  Future<void> createFinancialData({
    required String enquiryId,
    required double subtotal,
    required double discountPercentage,
    required double gstPercentage,
    required String currency,
    String? notes,
  }) async {
    state = const FinancialState.loading();

    try {
      final authState = ref.read(authControllerProvider);
      if (authState == null) {
        state = const FinancialState.failure('User not authenticated');
        return;
      }

      final repo = ref.read(financialRepoProvider);
      final financialData = repo.calculateFinancialData(
        enquiryId: enquiryId,
        subtotal: subtotal,
        discountPercentage: discountPercentage,
        gstPercentage: gstPercentage,
        currency: currency,
        notes: notes,
        createdBy: authState.id,
      );

      await repo.createFinancialData(financialData);
      state = const FinancialState.success();
    } catch (e) {
      state = FinancialState.failure('Failed to create financial data: $e');
    }
  }

  Future<void> updateFinancialData({
    required String financialDataId,
    required double subtotal,
    required double discountPercentage,
    required double gstPercentage,
    required String currency,
    String? notes,
  }) async {
    state = const FinancialState.loading();

    try {
      final authState = ref.read(authControllerProvider);
      if (authState == null) {
        state = const FinancialState.failure('User not authenticated');
        return;
      }

      final repo = ref.read(financialRepoProvider);
      final existingData = await repo.getFinancialData(financialDataId);
      if (existingData == null) {
        state = const FinancialState.failure('Financial data not found');
        return;
      }

      final updatedData = repo.calculateFinancialData(
        enquiryId: existingData.enquiryId,
        subtotal: subtotal,
        discountPercentage: discountPercentage,
        gstPercentage: gstPercentage,
        currency: currency,
        notes: notes,
        createdBy: existingData.createdBy,
      ).copyWith(
        id: financialDataId,
        createdAt: existingData.createdAt,
        updatedAt: DateTime.now(),
        updatedBy: authState.id,
      );

      await repo.updateFinancialData(updatedData);
      state = const FinancialState.success();
    } catch (e) {
      state = FinancialState.failure('Failed to update financial data: $e');
    }
  }

  Future<void> deleteFinancialData(String financialDataId) async {
    state = const FinancialState.loading();

    try {
      final repo = ref.read(financialRepoProvider);
      await repo.deleteFinancialData(financialDataId);
      state = const FinancialState.success();
    } catch (e) {
      state = FinancialState.failure('Failed to delete financial data: $e');
    }
  }

  void reset() {
    state = const FinancialState.idle();
  }
}

// Stream providers for real-time data
@riverpod
Stream<FinancialData?> financialDataByEnquiryId(FinancialDataByEnquiryIdRef ref, String enquiryId) {
  final repo = ref.watch(financialRepoProvider);
  return repo.getFinancialDataStream(enquiryId);
}

@riverpod
Stream<FinancialSettings> financialSettings(FinancialSettingsRef ref) {
  final repo = ref.watch(financialRepoProvider);
  return repo.getFinancialSettingsStream();
}

@riverpod
Future<FinancialSummary> financialSummary(FinancialSummaryRef ref, {
  required DateTime startDate,
  required DateTime endDate,
  String? userId,
}) async {
  final repo = ref.watch(financialRepoProvider);
  return repo.getFinancialSummary(
    startDate: startDate,
    endDate: endDate,
    userId: userId,
  );
}

@freezed
class FinancialState with _$FinancialState {
  const factory FinancialState.idle() = _Idle;
  const factory FinancialState.loading() = _Loading;
  const factory FinancialState.success() = _Success;
  const factory FinancialState.failure(String message) = _Failure;

  const FinancialState._();

  bool get isIdle => this is _Idle;
  bool get isLoading => this is _Loading;
  bool get isSuccess => this is _Success;
  bool get isFailure => this is _Failure;

  String? get errorMessage => whenOrNull(failure: (message) => message);
}
