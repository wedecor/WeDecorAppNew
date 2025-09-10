import 'package:flutter/material.dart';
import '../../domain/notification.dart';

class NotificationItem extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback? onTap;
  final VoidCallback? onMarkAsRead;
  final VoidCallback? onDelete;

  const NotificationItem({
    super.key,
    required this.notification,
    this.onTap,
    this.onMarkAsRead,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getNotificationColor(colorScheme),
          child: Icon(
            _getNotificationIcon(),
            color: Colors.white,
            size: 20,
          ),
        ),
        title: Text(
          notification.displayTitle,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              notification.displayBody,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: notification.isRead 
                    ? colorScheme.onSurfaceVariant 
                    : colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              notification.timeAgo,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!notification.isRead)
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  shape: BoxShape.circle,
                ),
              ),
            const SizedBox(width: 8),
            PopupMenuButton<String>(
              onSelected: (action) => _handleAction(context, action),
              itemBuilder: (context) => [
                if (!notification.isRead)
                  const PopupMenuItem(
                    value: 'mark_read',
                    child: Text('Mark as Read'),
                  ),
                const PopupMenuItem(
                  value: 'delete',
                  child: Text('Delete'),
                ),
              ],
            ),
          ],
        ),
        onTap: onTap,
        isThreeLine: true,
      ),
    );
  }

  Color _getNotificationColor(ColorScheme colorScheme) {
    switch (notification.type) {
      case 'assignment':
        return Colors.blue;
      case 'status_change':
        return Colors.orange;
      case 'new_enquiry':
        return Colors.green;
      case 'reminder':
        return Colors.purple;
      case 'general':
        return colorScheme.primary;
      default:
        return colorScheme.primary;
    }
  }

  IconData _getNotificationIcon() {
    switch (notification.type) {
      case 'assignment':
        return Icons.person_add;
      case 'status_change':
        return Icons.swap_horiz;
      case 'new_enquiry':
        return Icons.add_circle;
      case 'reminder':
        return Icons.schedule;
      case 'general':
        return Icons.notifications;
      default:
        return Icons.notifications;
    }
  }

  void _handleAction(BuildContext context, String action) {
    switch (action) {
      case 'mark_read':
        onMarkAsRead?.call();
        break;
      case 'delete':
        _showDeleteConfirmation(context);
        break;
    }
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Notification'),
        content: const Text('Are you sure you want to delete this notification?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              onDelete?.call();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
