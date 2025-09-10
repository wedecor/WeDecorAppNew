import 'package:freezed_annotation/freezed_annotation.dart';
import '../../auth/domain/user.dart';

part 'search_filters.freezed.dart';
part 'search_filters.g.dart';

@freezed
class SearchFilters with _$SearchFilters {
  const factory SearchFilters({
    @Default('') String query,
    @Default([]) List<String> statuses,
    @Default([]) List<String> eventTypes,
    @Default([]) List<String> assignedTo,
    @Default([]) List<String> sources,
    @Default([]) List<String> locations,
    DateTime? startDate,
    DateTime? endDate,
    @Default(SearchSortBy.createdAt) SearchSortBy sortBy,
    @Default(SearchSortOrder.desc) SearchSortOrder sortOrder,
    @Default(20) int pageSize,
    @Default(0) int pageOffset,
  }) = _SearchFilters;

  factory SearchFilters.fromJson(Map<String, dynamic> json) => _$SearchFiltersFromJson(json);
}

enum SearchSortBy {
  createdAt,
  updatedAt,
  customerName,
  eventDate,
  status,
  assignedTo,
}

enum SearchSortOrder {
  asc,
  desc,
}

@freezed
class SearchResult with _$SearchResult {
  const factory SearchResult({
    required List<dynamic> items,
    @Default(0) int totalCount,
    @Default(0) int pageOffset,
    @Default(20) int pageSize,
    @Default(false) bool hasMore,
  }) = _SearchResult;

  factory SearchResult.fromJson(Map<String, dynamic> json) => _$SearchResultFromJson(json);
}

@freezed
class FilterOption with _$FilterOption {
  const factory FilterOption({
    required String value,
    required String label,
    @Default(0) int count,
    @Default(true) bool isActive,
  }) = _FilterOption;

  factory FilterOption.fromJson(Map<String, dynamic> json) => _$FilterOptionFromJson(json);
}

@freezed
class FilterGroup with _$FilterGroup {
  const factory FilterGroup({
    required String key,
    required String label,
    required List<FilterOption> options,
    @Default(false) bool isExpanded,
  }) = _FilterGroup;

  factory FilterGroup.fromJson(Map<String, dynamic> json) => _$FilterGroupFromJson(json);
}

@freezed
class SearchState with _$SearchState {
  const factory SearchState({
    @Default(SearchFilters()) SearchFilters filters,
    @Default(false) bool isSearching,
    @Default(false) bool hasError,
    String? errorMessage,
    @Default(0) int totalResults,
    @Default(false) bool hasMore,
  }) = _SearchState;

  factory SearchState.fromJson(Map<String, dynamic> json) => _$SearchStateFromJson(json);
}
