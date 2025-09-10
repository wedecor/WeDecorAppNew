import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/search_filters.dart';
import '../infrastructure/search_repo.dart';
import '../../enquiries/domain/enquiry.dart';

part 'search_controller.g.dart';

@riverpod
class SearchController extends _$SearchController {
  @override
  SearchState build() {
    return const SearchState();
  }

  Future<void> search(SearchFilters filters) async {
    state = state.copyWith(
      filters: filters,
      isSearching: true,
      hasError: false,
      errorMessage: null,
    );

    try {
      final repo = ref.read(searchRepoProvider.notifier);
      final results = await repo.searchEnquiriesWithPagination(filters);
      
      state = state.copyWith(
        isSearching: false,
        totalResults: results.totalCount,
        hasMore: results.hasMore,
      );
    } catch (e) {
      state = state.copyWith(
        isSearching: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isSearching || !state.hasMore) return;

    final currentFilters = state.filters;
    final nextPageFilters = currentFilters.copyWith(
      pageOffset: currentFilters.pageOffset + currentFilters.pageSize,
    );

    state = state.copyWith(isSearching: true);

    try {
      final repo = ref.read(searchRepoProvider.notifier);
      final results = await repo.searchEnquiriesWithPagination(nextPageFilters);
      
      state = state.copyWith(
        filters: nextPageFilters,
        isSearching: false,
        hasMore: results.hasMore,
      );
    } catch (e) {
      state = state.copyWith(
        isSearching: false,
        hasError: true,
        errorMessage: e.toString(),
      );
    }
  }

  void updateFilters(SearchFilters filters) {
    state = state.copyWith(filters: filters);
  }

  void clearFilters() {
    state = state.copyWith(
      filters: const SearchFilters(),
      hasError: false,
      errorMessage: null,
    );
  }

  void reset() {
    state = const SearchState();
  }
}

@riverpod
Future<List<Enquiry>> searchResults(SearchResultsRef ref, SearchFilters filters) async {
  final repo = ref.read(searchRepoProvider.notifier);
  return await repo.searchEnquiries(filters);
}

@riverpod
Future<SearchResult> searchResultsWithPagination(SearchResultsWithPaginationRef ref, SearchFilters filters) async {
  final repo = ref.read(searchRepoProvider.notifier);
  return await repo.searchEnquiriesWithPagination(filters);
}

@riverpod
Future<List<FilterGroup>> filterOptions(FilterOptionsRef ref) async {
  final repo = ref.read(searchRepoProvider.notifier);
  return await repo.getFilterOptions();
}

@riverpod
Future<List<Enquiry>> enquiriesByStatus(EnquiriesByStatusRef ref, String status) async {
  final filters = SearchFilters(statuses: [status]);
  final repo = ref.read(searchRepoProvider.notifier);
  return await repo.searchEnquiries(filters);
}

@riverpod
Future<List<Enquiry>> enquiriesByEventType(EnquiriesByEventTypeRef ref, String eventType) async {
  final filters = SearchFilters(eventTypes: [eventType]);
  final repo = ref.read(searchRepoProvider.notifier);
  return await repo.searchEnquiries(filters);
}

@riverpod
Future<List<Enquiry>> enquiriesByAssignee(EnquiriesByAssigneeRef ref, String assignee) async {
  final filters = SearchFilters(assignedTo: [assignee]);
  final repo = ref.read(searchRepoProvider.notifier);
  return await repo.searchEnquiries(filters);
}
