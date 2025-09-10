import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../application/notification_controller.dart';
import '../widgets/notification_item.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        actions: [
          Consumer(
            builder: (context, ref, child) {
              final unreadCountAsync = ref.watch(unreadCountProvider);
              return unreadCountAsync.when(
                data: (unreadCount) => Stack(
                  children: [
                    IconButton(
                      onPressed: () => _markAllAsRead(context, ref),
                      icon: const Icon(Icons.done_all),
                      tooltip: 'Mark all as read',
                    ),
                    if (unreadCount > 0)
                      Positioned(
                        right: 8,
                        top: 8,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: colorScheme.error,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Text(
                            '$unreadCount',
                            style: TextStyle(
                              color: colorScheme.onError,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
                loading: () => IconButton(
                  onPressed: () => _markAllAsRead(context, ref),
                  icon: const Icon(Icons.done_all),
                  tooltip: 'Mark all as read',
                ),
                error: (error, stack) => IconButton(
                  onPressed: () => _markAllAsRead(context, ref),
                  icon: const Icon(Icons.done_all),
                  tooltip: 'Mark all as read',
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer(
        builder: (context, ref, child) {
          final notificationsAsync = ref.watch(userNotificationsProvider);

          return notificationsAsync.when(
            data: (notifications) {
              if (notifications.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.notifications_none,
                        size: 64,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No notifications',
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'You\'ll see notifications here when they arrive',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  // Refresh notifications
                  ref.invalidate(userNotificationsProvider);
                },
                child: ListView.builder(
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    final notification = notifications[index];
                    return NotificationItem(
                      notification: notification,
                      onTap: () => _handleNotificationTap(context, ref, notification),
                      onMarkAsRead: () => _markAsRead(context, ref, notification.id),
                      onDelete: () => _deleteNotification(context, ref, notification.id),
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
                    'Error loading notifications',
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
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      ref.invalidate(userNotificationsProvider);
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _handleNotificationTap(BuildContext context, WidgetRef ref, notification) {
    // Mark as read if not already read
    if (!notification.isRead) {
      _markAsRead(context, ref, notification.id);
    }

    // Navigate to enquiry if applicable
    if (notification.enquiryId != null) {
      // TODO: Navigate to enquiry detail
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Navigate to enquiry: ${notification.enquiryId}'),
        ),
      );
    }
  }

  void _markAsRead(BuildContext context, WidgetRef ref, String notificationId) {
    ref.read(notificationControllerProvider.notifier).markAsRead(notificationId);
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notification marked as read'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _markAllAsRead(BuildContext context, WidgetRef ref) {
    ref.read(notificationControllerProvider.notifier).markAllAsRead();
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _deleteNotification(BuildContext context, WidgetRef ref, String notificationId) {
    ref.read(notificationControllerProvider.notifier).deleteNotification(notificationId);
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notification deleted'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
