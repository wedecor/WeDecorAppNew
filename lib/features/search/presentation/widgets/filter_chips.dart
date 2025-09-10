import 'package:flutter/material.dart';
import '../../domain/search_filters.dart';

class FilterChips extends StatelessWidget {
  final SearchFilters filters;
  final ValueChanged<SearchFilters> onFiltersChanged;

  const FilterChips({
    super.key,
    required this.filters,
    required this.onFiltersChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        if (filters.statuses.isNotEmpty)
          ...filters.statuses.map((status) => _buildFilterChip(
                context,
                'Status: $status',
                () => _removeStatus(status),
                colorScheme.primary,
              )),
        
        if (filters.eventTypes.isNotEmpty)
          ...filters.eventTypes.map((eventType) => _buildFilterChip(
                context,
                'Event: $eventType',
                () => _removeEventType(eventType),
                colorScheme.secondary,
              )),
        
        if (filters.assignedTo.isNotEmpty)
          ...filters.assignedTo.map((assignee) => _buildFilterChip(
                context,
                'Assigned: $assignee',
                () => _removeAssignee(assignee),
                colorScheme.tertiary,
              )),
        
        if (filters.sources.isNotEmpty)
          ...filters.sources.map((source) => _buildFilterChip(
                context,
                'Source: $source',
                () => _removeSource(source),
                colorScheme.error,
              )),
        
        if (filters.locations.isNotEmpty)
          ...filters.locations.map((location) => _buildFilterChip(
                context,
                'Location: $location',
                () => _removeLocation(location),
                colorScheme.outline,
              )),
        
        if (filters.startDate != null || filters.endDate != null)
          _buildFilterChip(
            context,
            _getDateRangeText(),
            _removeDateRange,
            colorScheme.primaryContainer,
          ),
        
        if (filters.query.isNotEmpty)
          _buildFilterChip(
            context,
            'Query: "${filters.query}"',
            _removeQuery,
            colorScheme.surfaceVariant,
          ),
        
        if (_hasActiveFilters())
          _buildFilterChip(
            context,
            'Clear All',
            _clearAllFilters,
            colorScheme.outline,
            isAction: true,
          ),
      ],
    );
  }

  Widget _buildFilterChip(
    BuildContext context,
    String label,
    VoidCallback onRemove,
    Color color, {
    bool isAction = false,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Chip(
      label: Text(
        label,
        style: theme.textTheme.bodySmall?.copyWith(
          color: isAction ? colorScheme.onSurface : color,
        ),
      ),
      backgroundColor: isAction ? colorScheme.surface : color.withOpacity(0.1),
      side: BorderSide(
        color: isAction ? colorScheme.outline : color,
        width: 1,
      ),
      deleteIcon: isAction
          ? Icon(
              Icons.clear_all,
              size: 16,
              color: colorScheme.onSurface,
            )
          : Icon(
              Icons.close,
              size: 16,
              color: color,
            ),
      onDeleted: onRemove,
    );
  }

  String _getDateRangeText() {
    if (filters.startDate != null && filters.endDate != null) {
      return 'Date: ${_formatDate(filters.startDate!)} - ${_formatDate(filters.endDate!)}';
    } else if (filters.startDate != null) {
      return 'From: ${_formatDate(filters.startDate!)}';
    } else if (filters.endDate != null) {
      return 'To: ${_formatDate(filters.endDate!)}';
    }
    return 'Date Range';
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  bool _hasActiveFilters() {
    return filters.statuses.isNotEmpty ||
           filters.eventTypes.isNotEmpty ||
           filters.assignedTo.isNotEmpty ||
           filters.sources.isNotEmpty ||
           filters.locations.isNotEmpty ||
           filters.startDate != null ||
           filters.endDate != null ||
           filters.query.isNotEmpty;
  }

  void _removeStatus(String status) {
    final newStatuses = List<String>.from(filters.statuses)..remove(status);
    onFiltersChanged(filters.copyWith(statuses: newStatuses));
  }

  void _removeEventType(String eventType) {
    final newEventTypes = List<String>.from(filters.eventTypes)..remove(eventType);
    onFiltersChanged(filters.copyWith(eventTypes: newEventTypes));
  }

  void _removeAssignee(String assignee) {
    final newAssignedTo = List<String>.from(filters.assignedTo)..remove(assignee);
    onFiltersChanged(filters.copyWith(assignedTo: newAssignedTo));
  }

  void _removeSource(String source) {
    final newSources = List<String>.from(filters.sources)..remove(source);
    onFiltersChanged(filters.copyWith(sources: newSources));
  }

  void _removeLocation(String location) {
    final newLocations = List<String>.from(filters.locations)..remove(location);
    onFiltersChanged(filters.copyWith(locations: newLocations));
  }

  void _removeDateRange() {
    onFiltersChanged(filters.copyWith(
      startDate: null,
      endDate: null,
    ));
  }

  void _removeQuery() {
    onFiltersChanged(filters.copyWith(query: ''));
  }

  void _clearAllFilters() {
    onFiltersChanged(const SearchFilters());
  }
}
