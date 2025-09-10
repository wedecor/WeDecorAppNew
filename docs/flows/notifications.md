# Notifications System Documentation

## Overview
The notifications system provides comprehensive in-app and push notification capabilities for the We Decor Enquiries application. It includes real-time notifications for enquiry assignments, status changes, and other important events, with Firebase Cloud Messaging (FCM) integration for push notifications.

## Architecture

### Domain Layer
- **AppNotification**: Core notification model with metadata and timestamps
- **NotificationType**: Structured notification types with specific data
- **FCMToken**: FCM token management for push notifications

### Infrastructure Layer
- **NotificationRepo**: Firestore-based notification storage and FCM integration
- **Token Management**: FCM token registration and cleanup
- **Real-time Streams**: Live notification updates

### Application Layer
- **NotificationController**: Riverpod StateNotifier for notification management
- **Stream Providers**: Real-time notification data providers
- **State Management**: Loading, success, and error states

### Presentation Layer
- **NotificationsScreen**: Full notification management interface
- **NotificationItem**: Individual notification display component
- **NotificationBell**: App bar notification indicator with badge

## Notification Types

### Assignment Notifications
- **Trigger**: When an enquiry is assigned to a user
- **Recipients**: Assigned user
- **Data**: Enquiry ID, enquiry title, assigner name
- **UI**: Blue icon with person_add symbol

### Status Change Notifications
- **Trigger**: When enquiry status is updated
- **Recipients**: Enquiry creator and assignee
- **Data**: Enquiry ID, old status, new status, changer name
- **UI**: Orange icon with swap_horiz symbol

### New Enquiry Notifications
- **Trigger**: When a new enquiry is created
- **Recipients**: All admin users
- **Data**: Enquiry ID, enquiry title, customer name
- **UI**: Green icon with add_circle symbol

### Reminder Notifications
- **Trigger**: Scheduled reminders for enquiries
- **Recipients**: Relevant users
- **Data**: Enquiry ID, reminder type, reminder date
- **UI**: Purple icon with schedule symbol

### General Notifications
- **Trigger**: System-wide announcements
- **Recipients**: All users or specific groups
- **Data**: Custom title, body, and metadata
- **UI**: Primary color icon with notifications symbol

## Data Model

### AppNotification Structure
```dart
class AppNotification {
  String id;                    // Unique notification ID
  String title;                 // Notification title
  String body;                  // Notification body text
  String type;                  // Notification type
  String recipientId;           // User ID of recipient
  String recipientName;         // Display name of recipient
  DateTime createdAt;           // Creation timestamp
  bool isRead;                  // Read status
  DateTime? readAt;             // Read timestamp
  String? enquiryId;            // Related enquiry ID
  String? enquiryTitle;         // Related enquiry title
  Map<String, dynamic>? data;   // Additional metadata
  String? imageUrl;             // Optional image URL
}
```

### FCMToken Structure
```dart
class FCMToken {
  String userId;                // User ID
  String token;                 // FCM token
  DateTime createdAt;           // Token creation time
  DateTime updatedAt;           // Last update time
  bool isActive;                // Token validity
  String? platform;             // Platform (web, android, ios)
  String? appVersion;           // App version
}
```

## FCM Integration

### Token Management
- **Registration**: Automatic token generation and storage
- **Validation**: Token validity checking and cleanup
- **Platform Detection**: Web, Android, iOS platform support
- **Version Tracking**: App version for token management

### Push Notification Flow
1. **Token Generation**: FCM generates device token
2. **Token Storage**: Token saved to Firestore with user mapping
3. **Notification Creation**: Server creates notification record
4. **FCM Sending**: Push notification sent via FCM
5. **In-App Display**: Notification displayed in app interface

### Error Handling
- **Token Expiry**: Automatic token refresh and cleanup
- **Network Issues**: Graceful fallback to in-app notifications
- **Permission Denied**: User-friendly permission prompts
- **Delivery Failures**: Retry mechanisms and error logging

## User Interface

### Notifications Screen
- **List View**: Chronological notification display
- **Filtering**: Unread notifications filter
- **Actions**: Mark as read, delete, mark all as read
- **Navigation**: Tap to navigate to related enquiry
- **Refresh**: Pull-to-refresh functionality

### Notification Item
- **Visual Indicators**: Color-coded icons by type
- **Status Badge**: Unread indicator dot
- **Time Display**: Human-readable time ago
- **Actions**: Context menu with read/delete options
- **Responsive**: Adaptive layout for different screen sizes

### Notification Bell
- **Badge Count**: Unread notification count display
- **Real-time Updates**: Live count updates
- **Navigation**: Tap to open notifications screen
- **Loading States**: Graceful loading and error handling

## State Management

### NotificationController States
- **Idle**: Initial state
- **Loading**: Operation in progress
- **Success**: Operation completed successfully
- **Failure**: Operation failed with error message

### Stream Providers
- **userNotificationsProvider**: All user notifications
- **unreadNotificationsProvider**: Unread notifications only
- **unreadCountProvider**: Unread count for badge display

## Integration Points

### Enquiry Operations
- **Create Enquiry**: Notify admins of new enquiry
- **Assign Enquiry**: Notify assignee of assignment
- **Update Status**: Notify relevant users of status change
- **Delete Enquiry**: Notify users of enquiry deletion

### Activity Logging
- **Automatic Notifications**: Notifications sent with activity logs
- **Consistent Data**: Notification data matches activity log data
- **Audit Trail**: Complete notification history

## Real-time Features

### Live Updates
- **Stream Providers**: Real-time notification streams
- **Automatic Refresh**: UI updates without user action
- **Efficient Queries**: Optimized Firestore queries
- **Connection Management**: Proper stream disposal

### Performance Optimization
- **Lazy Loading**: Load notifications on demand
- **Pagination**: Handle large notification lists
- **Caching**: Riverpod provider caching
- **Memory Management**: Proper resource cleanup

## Security Considerations

### Access Control
- **User Isolation**: Users only see their own notifications
- **Role-based Access**: Different notification types for different roles
- **Data Validation**: Server-side validation of notification data
- **Permission Checks**: FCM permission validation

### Data Protection
- **Sensitive Data**: Careful handling of personal information
- **Token Security**: Secure FCM token storage
- **Audit Logging**: Track notification access and actions
- **Privacy**: Respect user notification preferences

## Error Handling

### Network Errors
- **Offline Support**: Queue notifications for later sync
- **Retry Logic**: Automatic retry on connection restore
- **Fallback**: In-app notifications when FCM unavailable
- **User Feedback**: Clear error messages and recovery options

### FCM Errors
- **Token Issues**: Handle invalid or expired tokens
- **Permission Denied**: Guide users to enable notifications
- **Delivery Failures**: Log and retry failed deliveries
- **Rate Limiting**: Handle FCM rate limits gracefully

## Testing Strategy

### Unit Tests
- **Domain Models**: Test notification and token models
- **Controllers**: Test notification management logic
- **Repository**: Test Firestore operations (mocked)
- **Widgets**: Test notification UI components

### Integration Tests
- **End-to-End Flow**: Complete notification workflow
- **FCM Integration**: Test push notification delivery
- **Real-time Updates**: Test live notification streams
- **Error Scenarios**: Test failure handling and recovery

### Widget Tests
- **Notification Display**: Test notification item rendering
- **User Interactions**: Test tap, swipe, and menu actions
- **Loading States**: Test loading and error states
- **Badge Updates**: Test notification count updates

## Future Enhancements

### Planned Features
- **Rich Notifications**: Support for images and actions
- **Notification Groups**: Group related notifications
- **Custom Sounds**: Platform-specific notification sounds
- **Scheduled Notifications**: Time-based notification delivery

### Technical Improvements
- **Offline Queue**: Local notification storage and sync
- **Push Analytics**: Notification delivery and engagement tracking
- **A/B Testing**: Test different notification formats
- **Performance**: Optimize for large notification volumes

### UI Enhancements
- **Notification Settings**: User preference management
- **Bulk Actions**: Select and manage multiple notifications
- **Search**: Search through notification history
- **Categories**: Filter notifications by type or enquiry

## API Reference

### NotificationController
```dart
// Initialize notifications
await controller.initializeNotifications();

// Mark notification as read
await controller.markAsRead(notificationId);

// Mark all as read
await controller.markAllAsRead();

// Delete notification
await controller.deleteNotification(notificationId);
```

### Stream Providers
```dart
// Watch user notifications
final notifications = ref.watch(userNotificationsProvider);

// Watch unread notifications
final unread = ref.watch(unreadNotificationsProvider);

// Watch unread count
final count = ref.watch(unreadCountProvider);
```

### NotificationRepo
```dart
// Send assignment notification
await repo.sendAssignmentNotification(
  assigneeId: userId,
  enquiryId: enquiryId,
  enquiryTitle: title,
  assignerName: name,
);

// Send status change notification
await repo.sendStatusChangeNotification(
  enquiryId: enquiryId,
  enquiryTitle: title,
  oldStatus: oldStatus,
  newStatus: newStatus,
  changerName: name,
  recipientIds: [userId1, userId2],
);
```
