import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../application/enquiry_controller.dart';
import '../../domain/enquiry.dart';
import '../widgets/enquiry_list_item.dart';
import '../widgets/enquiry_form.dart';
import '../../../search/presentation/screens/search_screen.dart';

class EnquiryListScreen extends ConsumerWidget {
  final String title;
  final String? filterStatus;
  final bool isAdmin;

  const EnquiryListScreen({
    super.key,
    required this.title,
    this.filterStatus,
    this.isAdmin = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Choose the appropriate stream based on role and filters
    final enquiriesStream = isAdmin
        ? (filterStatus != null
            ? ref.watch(enquiriesByStatusProvider(filterStatus!))
            : ref.watch(allEnquiriesProvider))
        : ref.watch(userEnquiriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SearchScreen(),
                ),
              );
            },
          ),
          if (isAdmin)
            PopupMenuButton<String>(
              onSelected: (status) {
                // Navigate to filtered view
                context.go('/admin/enquiries?status=$status');
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'all',
                  child: Text('All Enquiries'),
                ),
                const PopupMenuItem(
                  value: 'pending',
                  child: Text('Pending'),
                ),
                const PopupMenuItem(
                  value: 'in_progress',
                  child: Text('In Progress'),
                ),
                const PopupMenuItem(
                  value: 'completed',
                  child: Text('Completed'),
                ),
                const PopupMenuItem(
                  value: 'cancelled',
                  child: Text('Cancelled'),
                ),
              ],
              child: const Icon(Icons.filter_list),
            ),
        ],
      ),
      body: Consumer(
        builder: (context, ref, child) {
          final enquiriesAsync = isAdmin
              ? (filterStatus != null
                  ? ref.watch(enquiriesByStatusProvider(filterStatus!))
                  : ref.watch(allEnquiriesProvider))
              : ref.watch(userEnquiriesProvider);

          return enquiriesAsync.when(
            data: (enquiries) {
              if (enquiries.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inbox_outlined,
                        size: 64,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No enquiries found',
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isAdmin
                            ? 'No enquiries have been created yet'
                            : 'You haven\'t created any enquiries yet',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  // Trigger a refresh by invalidating the provider
                  ref.invalidate(isAdmin ? allEnquiriesProvider : userEnquiriesProvider);
                },
                child: ListView.builder(
                  itemCount: enquiries.length,
                  itemBuilder: (context, index) {
                    final enquiry = enquiries[index];
                    return EnquiryListItem(
                      enquiry: enquiry,
                      onTap: () {
                        // Navigate to enquiry detail
                        context.go('/enquiry/${enquiry.id}');
                      },
                    );
                  },
                ),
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
                    'Error loading enquiries',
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
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('FloatingActionButton clicked!'); // Debug print
          _showCreateEnquiryDialog(context, ref);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showCreateEnquiryDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600, maxHeight: 700),
          child: Column(
            children: [
              AppBar(
                title: const Text('Create New Enquiry'),
                automaticallyImplyLeading: false,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: EnquiryForm(
                    onSuccess: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
