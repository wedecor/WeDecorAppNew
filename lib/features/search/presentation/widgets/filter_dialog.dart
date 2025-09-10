import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/search_filters.dart';
import '../../application/search_controller.dart';

class FilterDialog extends ConsumerStatefulWidget {
  final SearchFilters initialFilters;
  final ValueChanged<SearchFilters> onFiltersChanged;

  const FilterDialog({
    super.key,
    required this.initialFilters,
    required this.onFiltersChanged,
  });

  @override
  ConsumerState<FilterDialog> createState() => _FilterDialogState();
}

class _FilterDialogState extends ConsumerState<FilterDialog> {
  late SearchFilters _filters;
  late List<FilterGroup> _filterGroups;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _filters = widget.initialFilters;
    _loadFilterOptions();
  }

  Future<void> _loadFilterOptions() async {
    try {
      final options = await ref.read(filterOptionsProvider.future);
      setState(() {
        _filterGroups = options;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AlertDialog(
      title: Text(
        'Filter Enquiries',
        style: theme.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date Range
                    _buildDateRangeSection(theme, colorScheme),
                    const SizedBox(height: 24),
                    
                    // Filter Groups
                    ..._filterGroups.map((group) => _buildFilterGroup(
                          context,
                          group,
                          theme,
                          colorScheme,
                        )),
                  ],
                ),
              ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            setState(() {
              _filters = const SearchFilters();
            });
          },
          child: const Text('Clear All'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            widget.onFiltersChanged(_filters);
            Navigator.of(context).pop();
          },
          child: const Text('Apply'),
        ),
      ],
    );
  }

  Widget _buildDateRangeSection(ThemeData theme, ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date Range',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildDateField(
                'Start Date',
                _filters.startDate,
                (date) => setState(() {
                  _filters = _filters.copyWith(startDate: date);
                }),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildDateField(
                'End Date',
                _filters.endDate,
                (date) => setState(() {
                  _filters = _filters.copyWith(endDate: date);
                }),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDateField(String label, DateTime? value, ValueChanged<DateTime?> onChanged) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: value ?? DateTime.now(),
          firstDate: DateTime(2020),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );
        if (date != null) {
          onChanged(date);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: colorScheme.outline),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today,
              size: 16,
              color: colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                value != null
                    ? '${value.day}/${value.month}/${value.year}'
                    : label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: value != null
                      ? colorScheme.onSurface
                      : colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            if (value != null)
              IconButton(
                icon: const Icon(Icons.clear, size: 16),
                onPressed: () => onChanged(null),
                constraints: const BoxConstraints(),
                padding: EdgeInsets.zero,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterGroup(
    BuildContext context,
    FilterGroup group,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Text(
          group.label,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: group.options.map((option) {
            final isSelected = _isOptionSelected(group.key, option.value);
            
            return FilterChip(
              label: Text('${option.label} (${option.count})'),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _filters = _updateFilterSelection(group.key, option.value, selected);
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  bool _isOptionSelected(String groupKey, String value) {
    switch (groupKey) {
      case 'status':
        return _filters.statuses.contains(value);
      case 'eventType':
        return _filters.eventTypes.contains(value);
      case 'assignedTo':
        return _filters.assignedTo.contains(value);
      case 'source':
        return _filters.sources.contains(value);
      case 'location':
        return _filters.locations.contains(value);
      default:
        return false;
    }
  }

  SearchFilters _updateFilterSelection(String groupKey, String value, bool selected) {
    switch (groupKey) {
      case 'status':
        final newStatuses = List<String>.from(_filters.statuses);
        if (selected) {
          newStatuses.add(value);
        } else {
          newStatuses.remove(value);
        }
        return _filters.copyWith(statuses: newStatuses);
        
      case 'eventType':
        final newEventTypes = List<String>.from(_filters.eventTypes);
        if (selected) {
          newEventTypes.add(value);
        } else {
          newEventTypes.remove(value);
        }
        return _filters.copyWith(eventTypes: newEventTypes);
        
      case 'assignedTo':
        final newAssignedTo = List<String>.from(_filters.assignedTo);
        if (selected) {
          newAssignedTo.add(value);
        } else {
          newAssignedTo.remove(value);
        }
        return _filters.copyWith(assignedTo: newAssignedTo);
        
      case 'source':
        final newSources = List<String>.from(_filters.sources);
        if (selected) {
          newSources.add(value);
        } else {
          newSources.remove(value);
        }
        return _filters.copyWith(sources: newSources);
        
      case 'location':
        final newLocations = List<String>.from(_filters.locations);
        if (selected) {
          newLocations.add(value);
        } else {
          newLocations.remove(value);
        }
        return _filters.copyWith(locations: newLocations);
        
      default:
        return _filters;
    }
  }
}
