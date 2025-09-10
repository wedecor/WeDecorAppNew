import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_data.freezed.dart';
part 'dashboard_data.g.dart';

@freezed
class DashboardData with _$DashboardData {
  const factory DashboardData({
    required DashboardKpis kpis,
    required List<DailyEnquiryCount> weeklyTrend,
    required List<EventTypeCount> topEventTypes,
    required DateTime lastUpdated,
  }) = _DashboardData;

  factory DashboardData.fromJson(Map<String, dynamic> json) => _$DashboardDataFromJson(json);
}

@freezed
class DashboardKpis with _$DashboardKpis {
  const factory DashboardKpis({
    @Default(0) int totalEnquiries,
    @Default(0) int pendingEnquiries,
    @Default(0) int completedEnquiries,
    @Default(0) int assignedEnquiries,
    @Default(0) int unassignedEnquiries,
    @Default(0.0) double completionRate,
    @Default(0.0) double averageResponseTime,
  }) = _DashboardKpis;

  factory DashboardKpis.fromJson(Map<String, dynamic> json) => _$DashboardKpisFromJson(json);
}

@freezed
class DailyEnquiryCount with _$DailyEnquiryCount {
  const factory DailyEnquiryCount({
    required DateTime date,
    @Default(0) int count,
  }) = _DailyEnquiryCount;

  factory DailyEnquiryCount.fromJson(Map<String, dynamic> json) => _$DailyEnquiryCountFromJson(json);
}

@freezed
class EventTypeCount with _$EventTypeCount {
  const factory EventTypeCount({
    required String eventType,
    @Default(0) int count,
  }) = _EventTypeCount;

  factory EventTypeCount.fromJson(Map<String, dynamic> json) => _$EventTypeCountFromJson(json);
}

@freezed
class DashboardFilters with _$DashboardFilters {
  const factory DashboardFilters({
    @Default(7) int daysRange,
    DateTime? startDate,
    DateTime? endDate,
    String? assignedTo,
    String? eventType,
  }) = _DashboardFilters;

  factory DashboardFilters.fromJson(Map<String, dynamic> json) => _$DashboardFiltersFromJson(json);
}
