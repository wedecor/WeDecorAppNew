import 'package:flutter_test/flutter_test.dart';
import 'package:wedecor_enquiries/features/search/domain/search_filters.dart';

void main() {
  group('SearchFilters', () {
    test('should create basic search filters', () {
      const filters = SearchFilters(
        query: 'wedding',
        statuses: ['pending'],
        eventTypes: ['wedding'],
      );

      expect(filters.query, 'wedding');
      expect(filters.statuses, ['pending']);
      expect(filters.eventTypes, ['wedding']);
    });

    test('should create filters with date range', () {
      final startDate = DateTime(2024, 1, 1);
      final endDate = DateTime(2024, 1, 31);
      
      final filters = SearchFilters(
        startDate: startDate,
        endDate: endDate,
      );

      expect(filters.startDate, startDate);
      expect(filters.endDate, endDate);
    });

    test('should create filters with pagination', () {
      const filters = SearchFilters(
        pageSize: 50,
        pageOffset: 10,
      );

      expect(filters.pageSize, 50);
      expect(filters.pageOffset, 10);
    });
  });

  group('SearchSortBy', () {
    test('should have correct enum values', () {
      expect(SearchSortBy.values.length, 6);
      expect(SearchSortBy.createdAt, SearchSortBy.createdAt);
      expect(SearchSortBy.updatedAt, SearchSortBy.updatedAt);
      expect(SearchSortBy.customerName, SearchSortBy.customerName);
      expect(SearchSortBy.eventDate, SearchSortBy.eventDate);
      expect(SearchSortBy.status, SearchSortBy.status);
      expect(SearchSortBy.assignedTo, SearchSortBy.assignedTo);
    });
  });

  group('SearchSortOrder', () {
    test('should have correct enum values', () {
      expect(SearchSortOrder.values.length, 2);
      expect(SearchSortOrder.asc, SearchSortOrder.asc);
      expect(SearchSortOrder.desc, SearchSortOrder.desc);
    });
  });

  group('SearchResult', () {
    test('should create with basic values', () {
      final result = SearchResult(
        items: ['item1', 'item2'],
        totalCount: 100,
      );

      expect(result.items, ['item1', 'item2']);
      expect(result.totalCount, 100);
      expect(result.pageOffset, 0);
      expect(result.pageSize, 20);
      expect(result.hasMore, false);
    });

    test('should create with pagination values', () {
      final result = SearchResult(
        items: ['item1', 'item2'],
        totalCount: 100,
        pageOffset: 20,
        pageSize: 10,
        hasMore: true,
      );

      expect(result.items, ['item1', 'item2']);
      expect(result.totalCount, 100);
      expect(result.pageOffset, 20);
      expect(result.pageSize, 10);
      expect(result.hasMore, true);
    });
  });

  group('FilterOption', () {
    test('should create with basic values', () {
      const option = FilterOption(
        value: 'pending',
        label: 'Pending',
      );

      expect(option.value, 'pending');
      expect(option.label, 'Pending');
      expect(option.count, 0);
      expect(option.isActive, true);
    });

    test('should create with all values', () {
      const option = FilterOption(
        value: 'completed',
        label: 'Completed',
        count: 15,
        isActive: false,
      );

      expect(option.value, 'completed');
      expect(option.label, 'Completed');
      expect(option.count, 15);
      expect(option.isActive, false);
    });
  });

  group('FilterGroup', () {
    test('should create with basic values', () {
      const group = FilterGroup(
        key: 'status',
        label: 'Status',
        options: [],
      );

      expect(group.key, 'status');
      expect(group.label, 'Status');
      expect(group.options, []);
      expect(group.isExpanded, false);
    });

    test('should create with all values', () {
      const group = FilterGroup(
        key: 'eventType',
        label: 'Event Type',
        options: [
          FilterOption(value: 'wedding', label: 'Wedding', count: 10),
          FilterOption(value: 'corporate', label: 'Corporate', count: 5),
        ],
        isExpanded: true,
      );

      expect(group.key, 'eventType');
      expect(group.label, 'Event Type');
      expect(group.options.length, 2);
      expect(group.isExpanded, true);
    });
  });

  group('SearchState', () {
    test('should create with default values', () {
      const state = SearchState();

      expect(state.filters, const SearchFilters());
      expect(state.isSearching, false);
      expect(state.hasError, false);
      expect(state.errorMessage, null);
      expect(state.totalResults, 0);
      expect(state.hasMore, false);
    });

    test('should create with custom values', () {
      const filters = SearchFilters(query: 'test');
      const state = SearchState(
        filters: filters,
        isSearching: true,
        hasError: true,
        errorMessage: 'Test error',
        totalResults: 25,
        hasMore: true,
      );

      expect(state.filters, filters);
      expect(state.isSearching, true);
      expect(state.hasError, true);
      expect(state.errorMessage, 'Test error');
      expect(state.totalResults, 25);
      expect(state.hasMore, true);
    });
  });
}
