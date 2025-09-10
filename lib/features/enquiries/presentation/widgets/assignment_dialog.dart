import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/enquiry_controller.dart';
import '../../domain/enquiry.dart';

class AssignmentDialog extends ConsumerStatefulWidget {
  final Enquiry enquiry;
  final VoidCallback? onAssignmentChanged;

  const AssignmentDialog({
    super.key,
    required this.enquiry,
    this.onAssignmentChanged,
  });

  @override
  ConsumerState<AssignmentDialog> createState() => _AssignmentDialogState();
}

class _AssignmentDialogState extends ConsumerState<AssignmentDialog> {
  final _assigneeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _assigneeController.text = widget.enquiry.assignedToName ?? '';
  }

  @override
  void dispose() {
    _assigneeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AlertDialog(
      title: Text(widget.enquiry.isAssigned ? 'Reassign Enquiry' : 'Assign Enquiry'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.enquiry.isAssigned)
            Text(
              'Currently assigned to: ${widget.enquiry.assignedToName}',
              style: theme.textTheme.bodyMedium,
            ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _assigneeController,
            decoration: const InputDecoration(
              labelText: 'Assignee Name',
              hintText: 'Enter assignee name',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Assignee name is required';
              }
              return null;
            },
          ),
        ],
      ),
      actions: [
        if (widget.enquiry.isAssigned)
          TextButton(
            onPressed: () => _unassignEnquiry(context),
            child: const Text('Unassign'),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => _assignEnquiry(context),
          child: Text(widget.enquiry.isAssigned ? 'Reassign' : 'Assign'),
        ),
      ],
    );
  }

  void _assignEnquiry(BuildContext context) {
    final assigneeName = _assigneeController.text.trim();
    if (assigneeName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter assignee name'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // For now, we'll use a placeholder user ID
    // In a real app, you'd have a user selection mechanism
    const assigneeId = 'placeholder-user-id';

    ref.read(enquiryControllerProvider.notifier).assignEnquiry(
      widget.enquiry.id,
      assigneeId,
      assigneeName,
    );

    // Listen for success/error
    ref.listen<EnquiryState>(enquiryControllerProvider, (previous, next) {
      next.whenOrNull(
        success: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Enquiry assigned successfully'),
              backgroundColor: Colors.green,
            ),
          );
          widget.onAssignmentChanged?.call();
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

  void _unassignEnquiry(BuildContext context) {
    ref.read(enquiryControllerProvider.notifier).unassignEnquiry(
      widget.enquiry.id,
    );

    // Listen for success/error
    ref.listen<EnquiryState>(enquiryControllerProvider, (previous, next) {
      next.whenOrNull(
        success: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Enquiry unassigned successfully'),
              backgroundColor: Colors.green,
            ),
          );
          widget.onAssignmentChanged?.call();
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
