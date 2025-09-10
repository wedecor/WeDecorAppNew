import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/dashboard_data.dart';
import '../infrastructure/dashboard_repo.dart';

part 'dashboard_controller.g.dart';

@riverpod
class DashboardController extends _$DashboardController {
  @override
  Future<DashboardData> build() async {
    final repo = ref.read(dashboardRepoProvider.notifier);
    return await repo.build();
  }

  Future<void> refreshDashboard() async {
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(dashboardRepoProvider.notifier);
      final data = await repo.refreshDashboardData();
      state = AsyncValue.data(data);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<List<DailyEnquiryCount>> getEnquiryTrend({
    required int days,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final repo = ref.read(dashboardRepoProvider.notifier);
      return await repo.getEnquiryTrend(
        days: days,
        startDate: startDate,
        endDate: endDate,
      );
    } catch (error) {
      print('DashboardController: Error fetching enquiry trend: $error');
      rethrow;
    }
  }
}

@riverpod
Future<DashboardData> dashboardData(DashboardDataRef ref) {
  return ref.watch(dashboardRepoProvider.future);
}

@riverpod
Future<List<DailyEnquiryCount>> enquiryTrend(
  EnquiryTrendRef ref, {
  required int days,
  DateTime? startDate,
  DateTime? endDate,
}) {
  final controller = ref.read(dashboardControllerProvider.notifier);
  return controller.getEnquiryTrend(
    days: days,
    startDate: startDate,
    endDate: endDate,
  );
}

@riverpod
Future<DashboardKpis> dashboardKpis(DashboardKpisRef ref) async {
  final dashboardData = await ref.watch(dashboardDataProvider.future);
  return dashboardData.kpis;
}

@riverpod
Future<List<DailyEnquiryCount>> weeklyTrend(WeeklyTrendRef ref) async {
  final dashboardData = await ref.watch(dashboardDataProvider.future);
  return dashboardData.weeklyTrend;
}

@riverpod
Future<List<EventTypeCount>> topEventTypes(TopEventTypesRef ref) async {
  final dashboardData = await ref.watch(dashboardDataProvider.future);
  return dashboardData.topEventTypes;
}
