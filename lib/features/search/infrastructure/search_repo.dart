import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/search_filters.dart';
import '../../enquiries/domain/enquiry.dart';

part 'search_repo.g.dart';

@riverpod
class SearchRepo extends _$SearchRepo {
  @override
  Future<List<Enquiry>> build() async {
    return await _searchEnquiries(const SearchFilters());
  }

  Future<List<Enquiry>> searchEnquiries(SearchFilters filters) async {
    try {
      print('SearchRepo: Searching enquiries with filters: $filters');
      
      Query query = FirebaseFirestore.instance.collection('enquiries');
      
      // Apply filters
      if (filters.statuses.isNotEmpty) {
        query = query.where('status', whereIn: filters.statuses);
      }
      
      if (filters.eventTypes.isNotEmpty) {
        query = query.where('eventType', whereIn: filters.eventTypes);
      }
      
      if (filters.assignedTo.isNotEmpty) {
        query = query.where('assignedTo', whereIn: filters.assignedTo);
      }
      
      if (filters.sources.isNotEmpty) {
        query = query.where('source', whereIn: filters.sources);
      }
      
      if (filters.locations.isNotEmpty) {
        query = query.where('location', whereIn: filters.locations);
      }
      
      if (filters.startDate != null) {
        query = query.where('createdAt', isGreaterThanOrEqualTo: filters.startDate);
      }
      
      if (filters.endDate != null) {
        query = query.where('createdAt', isLessThanOrEqualTo: filters.endDate);
      }
      
      // Apply sorting
      String sortField = _getSortField(filters.sortBy);
      bool isDescending = filters.sortOrder == SearchSortOrder.desc;
      query = query.orderBy(sortField, descending: isDescending);
      
      // Apply pagination
      if (filters.pageOffset > 0) {
        // For pagination, we need to get the last document from the previous page
        // This is a simplified implementation - in production, you'd use cursor-based pagination
        query = query.limit(filters.pageOffset + filters.pageSize);
      } else {
        query = query.limit(filters.pageSize);
      }
      
      final snapshot = await query.get();
      List<Enquiry> enquiries = [];
      
      for (final doc in snapshot.docs) {
        try {
          final enquiry = Enquiry.fromJson(doc.data() as Map<String, dynamic>);
          
          // Apply text search if query is provided
          if (filters.query.isNotEmpty) {
            if (_matchesTextSearch(enquiry, filters.query)) {
              enquiries.add(enquiry);
            }
          } else {
            enquiries.add(enquiry);
          }
        } catch (e) {
          print('SearchRepo: Error parsing enquiry ${doc.id}: $e');
        }
      }
      
      // Apply pagination offset
      if (filters.pageOffset > 0) {
        enquiries = enquiries.skip(filters.pageOffset).toList();
      }
      
      print('SearchRepo: Found ${enquiries.length} enquiries');
      return enquiries;
    } catch (e) {
      print('SearchRepo: Error searching enquiries: $e');
      rethrow;
    }
  }

  Future<SearchResult> searchEnquiriesWithPagination(SearchFilters filters) async {
    try {
      print('SearchRepo: Searching enquiries with pagination: $filters');
      
      // Get total count first
      final totalCount = await _getTotalCount(filters);
      
      // Get paginated results
      final enquiries = await searchEnquiries(filters);
      
      final hasMore = (filters.pageOffset + filters.pageSize) < totalCount;
      
      return SearchResult(
        items: enquiries,
        totalCount: totalCount,
        pageOffset: filters.pageOffset,
        pageSize: filters.pageSize,
        hasMore: hasMore,
      );
    } catch (e) {
      print('SearchRepo: Error searching enquiries with pagination: $e');
      rethrow;
    }
  }

  Future<int> _getTotalCount(SearchFilters filters) async {
    try {
      Query query = FirebaseFirestore.instance.collection('enquiries');
      
      // Apply same filters as search
      if (filters.statuses.isNotEmpty) {
        query = query.where('status', whereIn: filters.statuses);
      }
      
      if (filters.eventTypes.isNotEmpty) {
        query = query.where('eventType', whereIn: filters.eventTypes);
      }
      
      if (filters.assignedTo.isNotEmpty) {
        query = query.where('assignedTo', whereIn: filters.assignedTo);
      }
      
      if (filters.sources.isNotEmpty) {
        query = query.where('source', whereIn: filters.sources);
      }
      
      if (filters.locations.isNotEmpty) {
        query = query.where('location', whereIn: filters.locations);
      }
      
      if (filters.startDate != null) {
        query = query.where('createdAt', isGreaterThanOrEqualTo: filters.startDate);
      }
      
      if (filters.endDate != null) {
        query = query.where('createdAt', isLessThanOrEqualTo: filters.endDate);
      }
      
      final snapshot = await query.get();
      return snapshot.docs.length;
    } catch (e) {
      print('SearchRepo: Error getting total count: $e');
      return 0;
    }
  }

  Future<List<Enquiry>> _searchEnquiries(SearchFilters filters) async {
    return await searchEnquiries(filters);
  }

  String _getSortField(SearchSortBy sortBy) {
    switch (sortBy) {
      case SearchSortBy.createdAt:
        return 'createdAt';
      case SearchSortBy.updatedAt:
        return 'updatedAt';
      case SearchSortBy.customerName:
        return 'customerName';
      case SearchSortBy.eventDate:
        return 'eventDate';
      case SearchSortBy.status:
        return 'status';
      case SearchSortBy.assignedTo:
        return 'assignedTo';
    }
  }

  bool _matchesTextSearch(Enquiry enquiry, String query) {
    final searchQuery = query.toLowerCase();
    
    return enquiry.customerName.toLowerCase().contains(searchQuery) ||
           enquiry.customerPhone.toLowerCase().contains(searchQuery) ||
           enquiry.customerEmail.toLowerCase().contains(searchQuery) ||
           enquiry.eventType.toLowerCase().contains(searchQuery) ||
           (enquiry.location?.toLowerCase().contains(searchQuery) ?? false) ||
           (enquiry.notes?.toLowerCase().contains(searchQuery) ?? false);
  }

  Future<List<FilterGroup>> getFilterOptions() async {
    try {
      print('SearchRepo: Getting filter options');
      
      // Get all enquiries to build filter options
      final snapshot = await FirebaseFirestore.instance
          .collection('enquiries')
          .get();
      
      final enquiries = snapshot.docs
          .map((doc) => Enquiry.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      
      // Build filter groups
      final statusOptions = _buildFilterOptions(
        enquiries.map((e) => e.status).toSet().toList(),
        'status',
      );
      
      final eventTypeOptions = _buildFilterOptions(
        enquiries.map((e) => e.eventType).toSet().toList(),
        'eventType',
      );
      
      final assignedToOptions = _buildFilterOptions(
        enquiries.map((e) => e.assignedTo).where((a) => a != null).cast<String>().toSet().toList(),
        'assignedTo',
      );
      
      final sourceOptions = _buildFilterOptions(
        enquiries.map((e) => e.source).where((s) => s != null).cast<String>().toSet().toList(),
        'source',
      );
      
      final locationOptions = _buildFilterOptions(
        enquiries.map((e) => e.location).where((l) => l != null).cast<String>().toSet().toList(),
        'location',
      );
      
      return [
        FilterGroup(
          key: 'status',
          label: 'Status',
          options: statusOptions,
        ),
        FilterGroup(
          key: 'eventType',
          label: 'Event Type',
          options: eventTypeOptions,
        ),
        FilterGroup(
          key: 'assignedTo',
          label: 'Assigned To',
          options: assignedToOptions,
        ),
        FilterGroup(
          key: 'source',
          label: 'Source',
          options: sourceOptions,
        ),
        FilterGroup(
          key: 'location',
          label: 'Location',
          options: locationOptions,
        ),
      ];
    } catch (e) {
      print('SearchRepo: Error getting filter options: $e');
      return [];
    }
  }

  List<FilterOption> _buildFilterOptions(List<String> values, String type) {
    final counts = <String, int>{};
    
    for (final value in values) {
      counts[value] = (counts[value] ?? 0) + 1;
    }
    
    return counts.entries
        .map((entry) => FilterOption(
              value: entry.key,
              label: entry.key,
              count: entry.value,
            ))
        .toList()
      ..sort((a, b) => b.count.compareTo(a.count));
  }
}
