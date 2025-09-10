import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification.freezed.dart';
part 'notification.g.dart';

@freezed
class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required String title,
    required String body,
    required String type,
    required String recipientId,
    required String recipientName,
    required DateTime createdAt,
    required bool isRead,
    DateTime? readAt,
    String? enquiryId,
    String? enquiryTitle,
    Map<String, dynamic>? data,
    String? imageUrl,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) => _$AppNotificationFromJson(json);

  const AppNotification._();

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }

  String get displayTitle => title;
  String get displayBody => body;
}

@freezed
class NotificationType with _$NotificationType {
  const factory NotificationType.assignment({
    required String enquiryId,
    required String enquiryTitle,
    required String assignerName,
  }) = AssignmentNotification;

  const factory NotificationType.statusChange({
    required String enquiryId,
    required String enquiryTitle,
    required String oldStatus,
    required String newStatus,
    required String changerName,
  }) = StatusChangeNotification;

  const factory NotificationType.newEnquiry({
    required String enquiryId,
    required String enquiryTitle,
    required String customerName,
  }) = NewEnquiryNotification;

  const factory NotificationType.reminder({
    required String enquiryId,
    required String enquiryTitle,
    required String reminderType,
    required DateTime reminderDate,
  }) = ReminderNotification;

  const factory NotificationType.general({
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) = GeneralNotification;

  const NotificationType._();

  String get type => when(
    assignment: (enquiryId, enquiryTitle, assignerName) => 'assignment',
    statusChange: (enquiryId, enquiryTitle, oldStatus, newStatus, changerName) => 'status_change',
    newEnquiry: (enquiryId, enquiryTitle, customerName) => 'new_enquiry',
    reminder: (enquiryId, enquiryTitle, reminderType, reminderDate) => 'reminder',
    general: (title, body, data) => 'general',
  );

  String get title => when(
    assignment: (enquiryId, enquiryTitle, assignerName) => 'Enquiry Assigned',
    statusChange: (enquiryId, enquiryTitle, oldStatus, newStatus, changerName) => 'Status Updated',
    newEnquiry: (enquiryId, enquiryTitle, customerName) => 'New Enquiry',
    reminder: (enquiryId, enquiryTitle, reminderType, reminderDate) => 'Reminder',
    general: (title, body, data) => title,
  );

  String get body => when(
    assignment: (enquiryId, enquiryTitle, assignerName) => 'You have been assigned to enquiry: $enquiryTitle',
    statusChange: (enquiryId, enquiryTitle, oldStatus, newStatus, changerName) => 'Status changed from ${_formatStatus(oldStatus)} to ${_formatStatus(newStatus)} for enquiry: $enquiryTitle',
    newEnquiry: (enquiryId, enquiryTitle, customerName) => 'New enquiry from $customerName: $enquiryTitle',
    reminder: (enquiryId, enquiryTitle, reminderType, reminderDate) => 'Reminder: $enquiryTitle',
    general: (title, body, data) => body,
  );

  Map<String, dynamic>? get notificationData => when(
    assignment: (enquiryId, enquiryTitle, assignerName) => {
      'enquiryId': enquiryId,
      'enquiryTitle': enquiryTitle,
      'assignerName': assignerName,
    },
    statusChange: (enquiryId, enquiryTitle, oldStatus, newStatus, changerName) => {
      'enquiryId': enquiryId,
      'enquiryTitle': enquiryTitle,
      'oldStatus': oldStatus,
      'newStatus': newStatus,
      'changerName': changerName,
    },
    newEnquiry: (enquiryId, enquiryTitle, customerName) => {
      'enquiryId': enquiryId,
      'enquiryTitle': enquiryTitle,
      'customerName': customerName,
    },
    reminder: (enquiryId, enquiryTitle, reminderType, reminderDate) => {
      'enquiryId': enquiryId,
      'enquiryTitle': enquiryTitle,
      'reminderType': reminderType,
      'reminderDate': reminderDate.toIso8601String(),
    },
    general: (title, body, data) => data,
  );

  String _formatStatus(String status) {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'in_progress':
        return 'In Progress';
      case 'completed':
        return 'Completed';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }
}

@freezed
class FCMToken with _$FCMToken {
  const factory FCMToken({
    required String userId,
    required String token,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isActive,
    String? platform,
    String? appVersion,
  }) = _FCMToken;

  factory FCMToken.fromJson(Map<String, dynamic> json) => _$FCMTokenFromJson(json);

  const FCMToken._();

  bool get isValid => isActive && token.isNotEmpty;
  
  Duration get age => DateTime.now().difference(createdAt);
  
  bool get isExpired => age.inDays > 30; // Tokens expire after 30 days
}
