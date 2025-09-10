import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../domain/enquiry.dart';

class EnquiryListItem extends StatelessWidget {
  final Enquiry enquiry;
  final VoidCallback? onTap;

  const EnquiryListItem({
    super.key,
    required this.enquiry,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: _getStatusColor(colorScheme),
          child: Icon(
            _getEventTypeIcon(),
            color: colorScheme.onPrimary,
            size: 20,
          ),
        ),
        title: Text(
          enquiry.customerName,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(enquiry.eventTypeDisplayName),
            if (enquiry.eventLocation.isNotEmpty)
              Text(
                enquiry.eventLocation,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            Text(
              'Event Date: ${enquiry.eventDate.day}/${enquiry.eventDate.month}/${enquiry.eventDate.year}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: _getStatusColor(colorScheme).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _getStatusColor(colorScheme).withOpacity(0.3),
                ),
              ),
              child: Text(
                enquiry.statusDisplayName,
                style: TextStyle(
                  color: _getStatusColor(colorScheme),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (enquiry.assignedToName != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  'Assigned to ${enquiry.assignedToName}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 10,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(ColorScheme colorScheme) {
    switch (enquiry.status) {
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

  IconData _getEventTypeIcon() {
    switch (enquiry.eventType) {
      case 'wedding':
        return Icons.favorite;
      case 'corporate':
        return Icons.business;
      case 'birthday':
        return Icons.cake;
      case 'anniversary':
        return Icons.celebration;
      default:
        return Icons.event;
    }
  }
}
