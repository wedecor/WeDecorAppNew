// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DashboardDataImpl _$$DashboardDataImplFromJson(Map<String, dynamic> json) =>
    _$DashboardDataImpl(
      kpis: DashboardKpis.fromJson(json['kpis'] as Map<String, dynamic>),
      weeklyTrend: (json['weeklyTrend'] as List<dynamic>)
          .map((e) => DailyEnquiryCount.fromJson(e as Map<String, dynamic>))
          .toList(),
      topEventTypes: (json['topEventTypes'] as List<dynamic>)
          .map((e) => EventTypeCount.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$$DashboardDataImplToJson(_$DashboardDataImpl instance) =>
    <String, dynamic>{
      'kpis': instance.kpis,
      'weeklyTrend': instance.weeklyTrend,
      'topEventTypes': instance.topEventTypes,
      'lastUpdated': instance.lastUpdated.toIso8601String(),
    };

_$DashboardKpisImpl _$$DashboardKpisImplFromJson(Map<String, dynamic> json) =>
    _$DashboardKpisImpl(
      totalEnquiries: (json['totalEnquiries'] as num?)?.toInt() ?? 0,
      pendingEnquiries: (json['pendingEnquiries'] as num?)?.toInt() ?? 0,
      completedEnquiries: (json['completedEnquiries'] as num?)?.toInt() ?? 0,
      assignedEnquiries: (json['assignedEnquiries'] as num?)?.toInt() ?? 0,
      unassignedEnquiries: (json['unassignedEnquiries'] as num?)?.toInt() ?? 0,
      completionRate: (json['completionRate'] as num?)?.toDouble() ?? 0.0,
      averageResponseTime:
          (json['averageResponseTime'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$DashboardKpisImplToJson(_$DashboardKpisImpl instance) =>
    <String, dynamic>{
      'totalEnquiries': instance.totalEnquiries,
      'pendingEnquiries': instance.pendingEnquiries,
      'completedEnquiries': instance.completedEnquiries,
      'assignedEnquiries': instance.assignedEnquiries,
      'unassignedEnquiries': instance.unassignedEnquiries,
      'completionRate': instance.completionRate,
      'averageResponseTime': instance.averageResponseTime,
    };

_$DailyEnquiryCountImpl _$$DailyEnquiryCountImplFromJson(
  Map<String, dynamic> json,
) => _$DailyEnquiryCountImpl(
  date: DateTime.parse(json['date'] as String),
  count: (json['count'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$DailyEnquiryCountImplToJson(
  _$DailyEnquiryCountImpl instance,
) => <String, dynamic>{
  'date': instance.date.toIso8601String(),
  'count': instance.count,
};

_$EventTypeCountImpl _$$EventTypeCountImplFromJson(Map<String, dynamic> json) =>
    _$EventTypeCountImpl(
      eventType: json['eventType'] as String,
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$EventTypeCountImplToJson(
  _$EventTypeCountImpl instance,
) => <String, dynamic>{
  'eventType': instance.eventType,
  'count': instance.count,
};

_$DashboardFiltersImpl _$$DashboardFiltersImplFromJson(
  Map<String, dynamic> json,
) => _$DashboardFiltersImpl(
  daysRange: (json['daysRange'] as num?)?.toInt() ?? 7,
  startDate: json['startDate'] == null
      ? null
      : DateTime.parse(json['startDate'] as String),
  endDate: json['endDate'] == null
      ? null
      : DateTime.parse(json['endDate'] as String),
  assignedTo: json['assignedTo'] as String?,
  eventType: json['eventType'] as String?,
);

Map<String, dynamic> _$$DashboardFiltersImplToJson(
  _$DashboardFiltersImpl instance,
) => <String, dynamic>{
  'daysRange': instance.daysRange,
  'startDate': instance.startDate?.toIso8601String(),
  'endDate': instance.endDate?.toIso8601String(),
  'assignedTo': instance.assignedTo,
  'eventType': instance.eventType,
};
