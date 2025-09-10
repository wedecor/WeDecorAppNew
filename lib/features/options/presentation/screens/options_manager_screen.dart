import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/options_controller.dart';
import '../../domain/dropdown_option.dart';
import '../widgets/option_item_widget.dart';
import '../widgets/add_option_dialog.dart';

class OptionsManagerScreen extends ConsumerWidget {
  const OptionsManagerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Dropdown Options'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        actions: [
          IconButton(
            onPressed: () => _initializeDefaults(context, ref),
            icon: const Icon(Icons.refresh),
            tooltip: 'Initialize Defaults',
          ),
        ],
      ),
      body: Consumer(
        builder: (context, ref, child) {
          final optionsState = ref.watch(optionsControllerProvider);
          final dropdownGroupsAsync = ref.watch(allDropdownGroupsProvider);

          return Column(
            children: [
              // Status indicator
              if (optionsState.isLoading)
                const LinearProgressIndicator(),
              if (optionsState.isFailure)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  color: colorScheme.errorContainer,
                  child: Text(
                    optionsState.errorMessage ?? 'An error occurred',
                    style: TextStyle(color: colorScheme.onErrorContainer),
                  ),
                ),
              
              // Dropdown groups list
              Expanded(
                child: dropdownGroupsAsync.when(
                  data: (groups) {
                    if (groups.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.settings,
                              size: 64,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No dropdown groups found',
                              style: theme.textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tap the refresh button to initialize defaults',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: groups.length,
                      itemBuilder: (context, index) {
                        final group = groups[index];
                        return _buildDropdownGroupCard(context, ref, group, theme, colorScheme);
                      },
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (error, stack) => Center(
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
                          'Error loading dropdown groups',
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          error.toString(),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDropdownGroupCard(
    BuildContext context,
    WidgetRef ref,
    DropdownGroup group,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ExpansionTile(
        title: Text(
          group.displayName,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          '${group.activeItemCount} active options',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        leading: CircleAvatar(
          backgroundColor: colorScheme.primary.withOpacity(0.1),
          child: Icon(
            _getGroupIcon(group.id),
            color: colorScheme.primary,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Options',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => _showAddOptionDialog(context, ref, group),
                      icon: const Icon(Icons.add, size: 16),
                      label: const Text('Add Option'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (group.activeItems.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'No options available',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  )
                else
                  ReorderableListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: group.activeItems.length,
                    onReorder: (oldIndex, newIndex) {
                      _reorderOptions(context, ref, group, oldIndex, newIndex);
                    },
                    itemBuilder: (context, index) {
                      final option = group.activeItems[index];
                      return OptionItemWidget(
                        key: ValueKey(option.value),
                        option: option,
                        onEdit: () => _showEditOptionDialog(context, ref, group, option),
                        onDelete: () => _deleteOption(context, ref, group, option),
                      );
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getGroupIcon(String groupId) {
    switch (groupId) {
      case 'eventTypes':
        return Icons.event;
      case 'statuses':
        return Icons.flag;
      case 'paymentStatuses':
        return Icons.payment;
      case 'sources':
        return Icons.source;
      case 'locations':
        return Icons.location_on;
      default:
        return Icons.list;
    }
  }

  void _initializeDefaults(BuildContext context, WidgetRef ref) {
    ref.read(optionsControllerProvider.notifier).initializeDefaults();
    
    ref.listen<OptionsState>(optionsControllerProvider, (previous, next) {
      next.whenOrNull(
        success: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Default options initialized successfully'),
              backgroundColor: Colors.green,
            ),
          );
        },
        failure: (message) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: Colors.red,
            ),
          );
        },
      );
    });
  }

  void _showAddOptionDialog(BuildContext context, WidgetRef ref, DropdownGroup group) {
    showDialog(
      context: context,
      builder: (context) => AddOptionDialog(
        group: group,
        onOptionAdded: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Option added successfully'),
              backgroundColor: Colors.green,
            ),
          );
        },
      ),
    );
  }

  void _showEditOptionDialog(BuildContext context, WidgetRef ref, DropdownGroup group, DropdownOption option) {
    showDialog(
      context: context,
      builder: (context) => AddOptionDialog(
        group: group,
        existingOption: option,
        onOptionAdded: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Option updated successfully'),
              backgroundColor: Colors.green,
            ),
          );
        },
      ),
    );
  }

  void _deleteOption(BuildContext context, WidgetRef ref, DropdownGroup group, DropdownOption option) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Option'),
        content: Text('Are you sure you want to delete "${option.label}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref.read(optionsControllerProvider.notifier).deleteOption(group.id, option.value);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Option deleted successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _reorderOptions(BuildContext context, WidgetRef ref, DropdownGroup group, int oldIndex, int newIndex) {
    final items = List<DropdownOption>.from(group.activeItems);
    if (newIndex > oldIndex) {
      newIndex -= 1;
    }
    final item = items.removeAt(oldIndex);
    items.insert(newIndex, item);
    
    ref.read(optionsControllerProvider.notifier).reorderOptions(group.id, items);
  }
}
