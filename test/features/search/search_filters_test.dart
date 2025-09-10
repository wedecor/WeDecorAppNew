import 'package:flutter_test/flutter_test.dart';
import 'package:wedecor_enquiries/features/search/domain/search_filters.dart';

void main() {
  group('SearchFilters', () {
    test('should create with default values', () {
      const filters = SearchFilters();

      expect(filters.query, '');
      expect(filters.statuses, []);
      expect(filters.eventTypes, []);
      expect(filters.assignedTo, []);
      expect(filters.sources, []);
      expect(filters.locations, []);
      expect(filters.startDate, null);
      expect(filters.endDate, null);
      expect(filters.sortBy, SearchSortBy.createdAt);
      expect(filters.sortOrder, SearchSortOrder.desc);
      expect(filters.pageSize, 20);
      expect(filters.pageOffset, 0);
    });

    test('should create with custom values', () {
      final startDate = DateTime(2024, 1, 1);
      final endDate = DateTime(2024, 1, 31);
      
      final filters = SearchFilters(
        query: 'wedding',
        statuses: ['pending', 'in_progress'],
        eventTypes: ['wedding', 'corporate'],
        assignedTo: ['user1', 'user2'],
        sources: ['website', 'phone'],
        locations: ['london', 'manchester'],
        startDate: startDate,
        endDate: endDate,
        sortBy: SearchSortBy.customerName,
        sortOrder: SearchSortOrder.asc,
        pageSize: 50,
        pageOffset: 10,
      );

      expect(filters.query, 'wedding');
      expect(filters.statuses, ['pending', 'in_progress']);
      expect(filters.eventTypes, ['wedding', 'corporate']);
      expect(filters.assignedTo, ['user1', 'user2']);
      expect(filters.sources, ['website', 'phone']);
      expect(filters.locations, ['london', 'manchester']);
      expect(filters.startDate, startDate);
      expect(filters.endDate, endDate);
      expect(filters.sortBy, SearchSortBy.customerName);
      expect(filters.sortOrder, SearchSortOrder.asc);
      expect(filters.pageSize, 50);
      expect(filters.pageOffset, 10);
    });

    test('should copy with new values', () {
      const original = SearchFilters();
      final updated = original.copyWith(
        query: 'test',
        statuses: ['pending'],
      );

      expect(updated.query, 'test');
      expect(updated.statuses, ['pending']);
      expect(updated.eventTypes, original.eventTypes);
      expect(updated.assignedTo, original.assignedTo);
    });
  });

  group('SearchResult', () {
    test('should create with correct values', () {
      final result = SearchResult(
        items: ['item1', 'item2'],
        totalCount: 100,
        pageOffset: 0,
        pageSize: 20,
        hasMore: true,
      );

      expect(result.items, ['item1', 'item2']);
      expect(result.totalCount, 100);
      expect(result.pageOffset, 0);
      expect(result.pageSize, 20);
      expect(result.hasMore, true);
    });
  });

  group('FilterOption', () {
    test('should create with correct values', () {
      const option = FilterOption(
        value: 'pending',
        label: 'Pending',
        count: 5,
        isActive: true,
      );

      expect(option.value, 'pending');
      expect(option.label, 'Pending');
      expect(option.count, 5);
      expect(option.isActive, true);
    });
  });

  group('FilterGroup', () {
    test('should create with correct values', () {
      const group = FilterGroup(
        key: 'status',
        label: 'Status',
        options: [
          FilterOption(value: 'pending', label: 'Pending', count: 5),
          FilterOption(value: 'completed', label: 'Completed', count: 10),
        ],
        isExpanded: false,
      );

      expect(group.key, 'status');
      expect(group.label, 'Status');
      expect(group.options.length, 2);
      expect(group.isExpanded, false);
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
        errorMessage: 'Error occurred',
        totalResults: 50,
        hasMore: true,
      );

      expect(state.filters, filters);
      expect(state.isSearching, true);
      expect(state.hasError, true);
      expect(state.errorMessage, 'Error occurred');
      expect(state.totalResults, 50);
      expect(state.hasMore, true);
    });
  });
}
