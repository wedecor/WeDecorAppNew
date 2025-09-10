import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../application/enquiry_controller.dart';
import '../../domain/enquiry.dart';
import '../../domain/activity_log.dart';
import '../widgets/activity_log_item.dart';
import '../widgets/status_update_dialog.dart';
import '../widgets/assignment_dialog.dart';
import '../../../finance/presentation/widgets/financial_summary.dart';
import '../../../finance/presentation/widgets/estimate_badge.dart';
import '../../../finance/application/financial_controller.dart';
import '../../../pdf/presentation/widgets/pdf_generation_dialog.dart';
import '../../../pdf/presentation/widgets/pdf_documents_list.dart';
import '../../../auth/application/auth_controller.dart';
import '../../../auth/domain/user.dart';

class EnquiryDetailScreen extends ConsumerWidget {
  final String enquiryId;

  const EnquiryDetailScreen({
    super.key,
    required this.enquiryId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Enquiry Details'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        actions: [
          PopupMenuButton<String>(
            onSelected: (action) => _handleMenuAction(context, ref, action),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Text('Edit Enquiry'),
              ),
              const PopupMenuItem(
                value: 'status',
                child: Text('Update Status'),
              ),
              const PopupMenuItem(
                value: 'assign',
                child: Text('Assign/Unassign'),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Text('Delete Enquiry'),
              ),
            ],
          ),
        ],
      ),
      body: Consumer(
        builder: (context, ref, child) {
          final enquiryAsync = ref.watch(enquiryByIdProvider(enquiryId));
          final authState = ref.watch(authControllerProvider);
          final isAdmin = authState?.role == UserRole.admin;

          return enquiryAsync.when(
            data: (enquiry) {
              if (enquiry == null) {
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
                        'Enquiry not found',
                        style: theme.textTheme.headlineSmall,
                      ),
                    ],
                  ),
                );
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildEnquiryInfoCard(context, enquiry, theme, colorScheme),
                    const SizedBox(height: 16),
                    _buildStatusCard(context, enquiry, theme, colorScheme),
                    const SizedBox(height: 16),
                    _buildAssignmentCard(context, enquiry, theme, colorScheme),
                    const SizedBox(height: 16),
                    _buildFinancialSection(context, ref, enquiry, theme, colorScheme, isAdmin),
                    const SizedBox(height: 16),
                    _buildPdfSection(context, ref, enquiry, theme, colorScheme, isAdmin),
                    const SizedBox(height: 16),
                    _buildActivityLogSection(context, ref, enquiry, theme, colorScheme),
                  ],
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
                    'Error loading enquiry',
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
    );
  }

  Widget _buildEnquiryInfoCard(
    BuildContext context,
    Enquiry enquiry,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enquiry Information',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildInfoRow('Customer Name', enquiry.customerName, theme),
            _buildInfoRow('Email', enquiry.customerEmail, theme),
            _buildInfoRow('Phone', enquiry.customerPhone, theme),
            _buildInfoRow('Event Type', enquiry.eventTypeDisplayName, theme),
            _buildInfoRow('Event Date', 
              '${enquiry.eventDate.day}/${enquiry.eventDate.month}/${enquiry.eventDate.year}', 
              theme),
            _buildInfoRow('Location', enquiry.eventLocation, theme),
            if (enquiry.description != null && enquiry.description!.isNotEmpty)
              _buildInfoRow('Description', enquiry.description!, theme),
            if (enquiry.estimatedBudget > 0)
              _buildInfoRow('Estimated Budget', '₹${enquiry.estimatedBudget}', theme),
            _buildInfoRow('Created', 
              '${enquiry.createdAt.day}/${enquiry.createdAt.month}/${enquiry.createdAt.year}', 
              theme),
            if (enquiry.createdByName != null)
              _buildInfoRow('Created By', enquiry.createdByName!, theme),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(
    BuildContext context,
    Enquiry enquiry,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Status',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _showStatusUpdateDialog(context, enquiry),
                  icon: const Icon(Icons.edit, size: 16),
                  label: const Text('Update'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getStatusColor(enquiry.status, colorScheme).withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _getStatusColor(enquiry.status, colorScheme).withOpacity(0.3),
                ),
              ),
              child: Text(
                enquiry.statusDisplayName,
                style: TextStyle(
                  color: _getStatusColor(enquiry.status, colorScheme),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAssignmentCard(
    BuildContext context,
    Enquiry enquiry,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Assignment',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _showAssignmentDialog(context, enquiry),
                  icon: const Icon(Icons.person_add, size: 16),
                  label: Text(enquiry.isAssigned ? 'Reassign' : 'Assign'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (enquiry.isAssigned)
              Row(
                children: [
                  Icon(
                    Icons.person,
                    size: 16,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Assigned to ${enquiry.assignedToName}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              )
            else
              Text(
                'Not assigned',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityLogSection(
    BuildContext context,
    WidgetRef ref,
    Enquiry enquiry,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Activity Log',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Consumer(
              builder: (context, ref, child) {
                final activityLogsAsync = ref.watch(activityLogsProvider(enquiry.id));

                return activityLogsAsync.when(
                  data: (logs) {
                    if (logs.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Text(
                            'No activity yet',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: logs.length,
                      itemBuilder: (context, index) {
                        final log = logs[index];
                        return ActivityLogItem(activityLog: log);
                      },
                    );
                  },
                  loading: () => const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  error: (error, stack) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        'Error loading activity log',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.error,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status, ColorScheme colorScheme) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'in_progress':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return colorScheme.primary;
    }
  }

  void _handleMenuAction(BuildContext context, WidgetRef ref, String action) {
    switch (action) {
      case 'edit':
        // TODO: Navigate to edit screen
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Edit functionality coming soon!')),
        );
        break;
      case 'status':
        // This will be handled by the status update button
        break;
      case 'assign':
        // This will be handled by the assignment button
        break;
      case 'delete':
        _showDeleteConfirmation(context, ref);
        break;
    }
  }

  void _showStatusUpdateDialog(BuildContext context, Enquiry enquiry) {
    showDialog(
      context: context,
      builder: (context) => StatusUpdateDialog(
        enquiry: enquiry,
        onStatusUpdated: () {
          // Refresh the enquiry data
          context.pop();
        },
      ),
    );
  }

  void _showAssignmentDialog(BuildContext context, Enquiry enquiry) {
    showDialog(
      context: context,
      builder: (context) => AssignmentDialog(
        enquiry: enquiry,
        onAssignmentChanged: () {
          // Refresh the enquiry data
          context.pop();
        },
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Enquiry'),
        content: const Text('Are you sure you want to delete this enquiry? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref.read(enquiryControllerProvider.notifier).deleteEnquiry(enquiryId);
              context.pop();
              context.pop(); // Go back to list
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Widget _buildFinancialSection(
    BuildContext context,
    WidgetRef ref,
    Enquiry enquiry,
    ThemeData theme,
    ColorScheme colorScheme,
    bool isAdmin,
  ) {
    if (isAdmin) {
      return FinancialSummaryWidget(
        enquiryId: enquiry.id,
        showFullDetails: true,
      );
    } else {
      // For staff, show only estimate badge
      return Consumer(
        builder: (context, ref, child) {
          final financialDataAsync = ref.watch(financialDataByEnquiryIdProvider(enquiry.id));
          
          return financialDataAsync.when(
            data: (financialData) {
              if (financialData == null) {
                return const SizedBox.shrink();
              }
              
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.assessment,
                      color: colorScheme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Estimate: ',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    EstimateBadgeWidget(amount: financialData.totalAmount),
                  ],
                ),
              );
            },
            loading: () => const SizedBox.shrink(),
            error: (error, stack) => const SizedBox.shrink(),
          );
        },
      );
    }
  }

  Widget _buildPdfSection(
    BuildContext context,
    WidgetRef ref,
    Enquiry enquiry,
    ThemeData theme,
    ColorScheme colorScheme,
    bool isAdmin,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'PDF Documents',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (isAdmin)
                  ElevatedButton.icon(
                    onPressed: () => _showPdfGenerationDialog(context, ref, enquiry),
                    icon: const Icon(Icons.add),
                    label: const Text('Generate PDF'),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            PdfDocumentsList(enquiryId: enquiry.id),
          ],
        ),
      ),
    );
  }

  void _showPdfGenerationDialog(BuildContext context, WidgetRef ref, Enquiry enquiry) {
    // Get financial data for the enquiry
    final financialDataAsync = ref.read(financialDataByEnquiryIdProvider(enquiry.id));
    
    financialDataAsync.when(
      data: (financialData) {
        showDialog(
          context: context,
          builder: (context) => PdfGenerationDialog(
            enquiry: enquiry,
            financialData: financialData,
          ),
        );
      },
      loading: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Loading financial data...'),
          ),
        );
      },
      error: (error, stack) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading financial data: $error'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      },
    );
  }
}
