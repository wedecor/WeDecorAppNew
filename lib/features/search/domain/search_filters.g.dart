// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_filters.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SearchFiltersImpl _$$SearchFiltersImplFromJson(
  Map<String, dynamic> json,
) => _$SearchFiltersImpl(
  query: json['query'] as String? ?? '',
  statuses:
      (json['statuses'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  eventTypes:
      (json['eventTypes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  assignedTo:
      (json['assignedTo'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  sources:
      (json['sources'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  locations:
      (json['locations'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  startDate: json['startDate'] == null
      ? null
      : DateTime.parse(json['startDate'] as String),
  endDate: json['endDate'] == null
      ? null
      : DateTime.parse(json['endDate'] as String),
  sortBy:
      $enumDecodeNullable(_$SearchSortByEnumMap, json['sortBy']) ??
      SearchSortBy.createdAt,
  sortOrder:
      $enumDecodeNullable(_$SearchSortOrderEnumMap, json['sortOrder']) ??
      SearchSortOrder.desc,
  pageSize: (json['pageSize'] as num?)?.toInt() ?? 20,
  pageOffset: (json['pageOffset'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$SearchFiltersImplToJson(_$SearchFiltersImpl instance) =>
    <String, dynamic>{
      'query': instance.query,
      'statuses': instance.statuses,
      'eventTypes': instance.eventTypes,
      'assignedTo': instance.assignedTo,
      'sources': instance.sources,
      'locations': instance.locations,
      'startDate': instance.startDate?.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
      'sortBy': _$SearchSortByEnumMap[instance.sortBy]!,
      'sortOrder': _$SearchSortOrderEnumMap[instance.sortOrder]!,
      'pageSize': instance.pageSize,
      'pageOffset': instance.pageOffset,
    };

const _$SearchSortByEnumMap = {
  SearchSortBy.createdAt: 'createdAt',
  SearchSortBy.updatedAt: 'updatedAt',
  SearchSortBy.customerName: 'customerName',
  SearchSortBy.eventDate: 'eventDate',
  SearchSortBy.status: 'status',
  SearchSortBy.assignedTo: 'assignedTo',
};

const _$SearchSortOrderEnumMap = {
  SearchSortOrder.asc: 'asc',
  SearchSortOrder.desc: 'desc',
};

_$SearchResultImpl _$$SearchResultImplFromJson(Map<String, dynamic> json) =>
    _$SearchResultImpl(
      items: json['items'] as List<dynamic>,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
      pageOffset: (json['pageOffset'] as num?)?.toInt() ?? 0,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 20,
      hasMore: json['hasMore'] as bool? ?? false,
    );

Map<String, dynamic> _$$SearchResultImplToJson(_$SearchResultImpl instance) =>
    <String, dynamic>{
      'items': instance.items,
      'totalCount': instance.totalCount,
      'pageOffset': instance.pageOffset,
      'pageSize': instance.pageSize,
      'hasMore': instance.hasMore,
    };

_$FilterOptionImpl _$$FilterOptionImplFromJson(Map<String, dynamic> json) =>
    _$FilterOptionImpl(
      value: json['value'] as String,
      label: json['label'] as String,
      count: (json['count'] as num?)?.toInt() ?? 0,
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$$FilterOptionImplToJson(_$FilterOptionImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
      'count': instance.count,
      'isActive': instance.isActive,
    };

_$FilterGroupImpl _$$FilterGroupImplFromJson(Map<String, dynamic> json) =>
    _$FilterGroupImpl(
      key: json['key'] as String,
      label: json['label'] as String,
      options: (json['options'] as List<dynamic>)
          .map((e) => FilterOption.fromJson(e as Map<String, dynamic>))
          .toList(),
      isExpanded: json['isExpanded'] as bool? ?? false,
    );

Map<String, dynamic> _$$FilterGroupImplToJson(_$FilterGroupImpl instance) =>
    <String, dynamic>{
      'key': instance.key,
      'label': instance.label,
      'options': instance.options,
      'isExpanded': instance.isExpanded,
    };

_$SearchStateImpl _$$SearchStateImplFromJson(Map<String, dynamic> json) =>
    _$SearchStateImpl(
      filters: json['filters'] == null
          ? const SearchFilters()
          : SearchFilters.fromJson(json['filters'] as Map<String, dynamic>),
      isSearching: json['isSearching'] as bool? ?? false,
      hasError: json['hasError'] as bool? ?? false,
      errorMessage: json['errorMessage'] as String?,
      totalResults: (json['totalResults'] as num?)?.toInt() ?? 0,
      hasMore: json['hasMore'] as bool? ?? false,
    );

Map<String, dynamic> _$$SearchStateImplToJson(_$SearchStateImpl instance) =>
    <String, dynamic>{
      'filters': instance.filters,
      'isSearching': instance.isSearching,
      'hasError': instance.hasError,
      'errorMessage': instance.errorMessage,
      'totalResults': instance.totalResults,
      'hasMore': instance.hasMore,
    };
