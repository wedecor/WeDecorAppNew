import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/search_filters.dart';
import '../../application/search_controller.dart';
import '../../../enquiries/presentation/widgets/enquiry_list_item.dart';

class SearchResults extends ConsumerWidget {
  final SearchFilters filters;
  final VoidCallback? onLoadMore;

  const SearchResults({
    super.key,
    required this.filters,
    this.onLoadMore,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    final searchState = ref.watch(searchControllerProvider);
    final searchResultsAsync = ref.watch(searchResultsWithPaginationProvider(filters));

    return searchResultsAsync.when(
      data: (results) {
        if (results.items.isEmpty) {
          return _buildEmptyState(context, theme, colorScheme);
        }

        return Column(
          children: [
            // Results header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Text(
                    '${results.totalCount} results found',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  if (searchState.isSearching)
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                ],
              ),
            ),
            
            // Results list
            Expanded(
              child: ListView.builder(
                itemCount: results.items.length + (results.hasMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == results.items.length) {
                    // Load more button
                    return _buildLoadMoreButton(
                      context,
                      theme,
                      colorScheme,
                      searchState.isSearching,
                    );
                  }
                  
                  final enquiry = results.items[index];
                  return EnquiryListItem(
                    enquiry: enquiry,
                    onTap: () {
                      // Navigate to enquiry detail
                      // This would be handled by the parent widget
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
      loading: () => _buildLoadingState(context, theme, colorScheme),
      error: (error, stack) => _buildErrorState(
        context,
        theme,
        colorScheme,
        error.toString(),
      ),
    );
  }

  Widget _buildEmptyState(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          Text(
            'No enquiries found',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search criteria',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    String error,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: colorScheme.error,
          ),
          const SizedBox(height: 16),
          Text(
            'Error loading results',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.error,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            error,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLoadMoreButton(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    bool isLoading,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : ElevatedButton(
                onPressed: onLoadMore,
                child: const Text('Load More'),
              ),
      ),
    );
  }
}
