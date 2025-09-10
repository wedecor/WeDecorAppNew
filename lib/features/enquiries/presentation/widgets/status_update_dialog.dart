import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/enquiry_controller.dart';
import '../../domain/enquiry.dart';

class StatusUpdateDialog extends ConsumerStatefulWidget {
  final Enquiry enquiry;
  final VoidCallback? onStatusUpdated;

  const StatusUpdateDialog({
    super.key,
    required this.enquiry,
    this.onStatusUpdated,
  });

  @override
  ConsumerState<StatusUpdateDialog> createState() => _StatusUpdateDialogState();
}

class _StatusUpdateDialogState extends ConsumerState<StatusUpdateDialog> {
  String _selectedStatus = '';

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.enquiry.status;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AlertDialog(
      title: const Text('Update Status'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Current status: ${widget.enquiry.statusDisplayName}',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _selectedStatus,
            decoration: const InputDecoration(
              labelText: 'New Status',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: 'pending', child: Text('Pending')),
              DropdownMenuItem(value: 'in_progress', child: Text('In Progress')),
              DropdownMenuItem(value: 'completed', child: Text('Completed')),
              DropdownMenuItem(value: 'cancelled', child: Text('Cancelled')),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _selectedStatus = value;
                });
              }
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _selectedStatus == widget.enquiry.status
              ? null
              : () => _updateStatus(context),
          child: const Text('Update'),
        ),
      ],
    );
  }

  void _updateStatus(BuildContext context) {
    if (_selectedStatus != widget.enquiry.status) {
      ref.read(enquiryControllerProvider.notifier).updateStatus(
        widget.enquiry.id,
        _selectedStatus,
      );

      // Listen for success/error
      ref.listen<EnquiryState>(enquiryControllerProvider, (previous, next) {
        next.whenOrNull(
          success: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Status updated successfully'),
                backgroundColor: Colors.green,
              ),
            );
            widget.onStatusUpdated?.call();
          },
          failure: (failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(failure.message),
                backgroundColor: Colors.red,
              ),
            );
          },
        );
      });
    }
  }
}
