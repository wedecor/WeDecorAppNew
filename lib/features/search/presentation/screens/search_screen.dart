import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/search_filters.dart';
import '../../application/search_controller.dart';
import '../widgets/search_bar.dart' as search_widgets;
import '../widgets/filter_chips.dart';
import '../widgets/filter_dialog.dart';
import '../widgets/search_results.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late SearchFilters _filters;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filters = const SearchFilters();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final searchState = ref.watch(searchControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Enquiries'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: search_widgets.SearchBar(
              initialQuery: _filters.query,
              onQueryChanged: (query) {
                setState(() {
                  _filters = _filters.copyWith(query: query);
                });
                _performSearch();
              },
              onSearchPressed: _performSearch,
            ),
          ),
          
          // Filter chips
          if (_hasActiveFilters())
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FilterChips(
                filters: _filters,
                onFiltersChanged: (filters) {
                  setState(() {
                    _filters = filters;
                  });
                  _performSearch();
                },
              ),
            ),
          
          // Search results
          Expanded(
            child: SearchResults(
              filters: _filters,
              onLoadMore: _loadMore,
            ),
          ),
        ],
      ),
    );
  }

  bool _hasActiveFilters() {
    return _filters.statuses.isNotEmpty ||
           _filters.eventTypes.isNotEmpty ||
           _filters.assignedTo.isNotEmpty ||
           _filters.sources.isNotEmpty ||
           _filters.locations.isNotEmpty ||
           _filters.startDate != null ||
           _filters.endDate != null ||
           _filters.query.isNotEmpty;
  }

  void _performSearch() {
    ref.read(searchControllerProvider.notifier).search(_filters);
  }

  void _loadMore() {
    ref.read(searchControllerProvider.notifier).loadMore();
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => FilterDialog(
        initialFilters: _filters,
        onFiltersChanged: (filters) {
          setState(() {
            _filters = filters;
          });
          _performSearch();
        },
      ),
    );
  }
}
