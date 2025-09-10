import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/notification.dart';

part 'notification_repo.g.dart';

@riverpod
NotificationRepo notificationRepo(NotificationRepoRef ref) {
  return NotificationRepo(FirebaseFirestore.instance, FirebaseMessaging.instance);
}

class NotificationRepo {
  final FirebaseFirestore _firestore;
  final FirebaseMessaging _messaging;

  NotificationRepo(this._firestore, this._messaging);

  CollectionReference<Map<String, dynamic>> get _notificationsCollection =>
      _firestore.collection('notifications');

  CollectionReference<Map<String, dynamic>> get _fcmTokensCollection =>
      _firestore.collection('fcmTokens');

  // FCM Token Management
  Future<String?> getFCMToken() async {
    try {
      return await _messaging.getToken();
    } catch (e) {
      print('Failed to get FCM token: $e');
      return null;
    }
  }

  Future<void> saveFCMToken(String userId, String token) async {
    try {
      final fcmToken = FCMToken(
        userId: userId,
        token: token,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isActive: true,
        platform: 'web', // TODO: Detect platform
        appVersion: '1.0.0', // TODO: Get from package info
      );

      await _fcmTokensCollection.doc(userId).set(fcmToken.toJson());
    } catch (e) {
      print('Failed to save FCM token: $e');
    }
  }

  Future<void> deleteFCMToken(String userId) async {
    try {
      await _fcmTokensCollection.doc(userId).delete();
    } catch (e) {
      print('Failed to delete FCM token: $e');
    }
  }

  // Notification Management
  Future<void> createNotification(AppNotification notification) async {
    try {
      await _notificationsCollection.add(notification.toJson());
    } catch (e) {
      print('Failed to create notification: $e');
      rethrow;
    }
  }

  Future<void> markAsRead(String notificationId) async {
    try {
      await _notificationsCollection.doc(notificationId).update({
        'isRead': true,
        'readAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      print('Failed to mark notification as read: $e');
    }
  }

  Future<void> markAllAsRead(String userId) async {
    try {
      final query = await _notificationsCollection
          .where('recipientId', isEqualTo: userId)
          .where('isRead', isEqualTo: false)
          .get();

      final batch = _firestore.batch();
      for (final doc in query.docs) {
        batch.update(doc.reference, {
          'isRead': true,
          'readAt': DateTime.now().toIso8601String(),
        });
      }
      await batch.commit();
    } catch (e) {
      print('Failed to mark all notifications as read: $e');
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    try {
      await _notificationsCollection.doc(notificationId).delete();
    } catch (e) {
      print('Failed to delete notification: $e');
    }
  }

  // Streams
  Stream<List<AppNotification>> getUserNotifications(String userId) {
    return _notificationsCollection
        .where('recipientId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => AppNotification.fromJson(doc.data()..['id'] = doc.id))
            .toList());
  }

  Stream<List<AppNotification>> getUnreadNotifications(String userId) {
    return _notificationsCollection
        .where('recipientId', isEqualTo: userId)
        .where('isRead', isEqualTo: false)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => AppNotification.fromJson(doc.data()..['id'] = doc.id))
            .toList());
  }

  // FCM Sending (for server-side implementation)
  Future<void> sendNotificationToUser({
    required String userId,
    required NotificationType notificationType,
    String? title,
    String? body,
  }) async {
    try {
      // Get user's FCM token
      final tokenDoc = await _fcmTokensCollection.doc(userId).get();
      if (!tokenDoc.exists) {
        print('No FCM token found for user: $userId');
        return;
      }

      final fcmToken = FCMToken.fromJson(tokenDoc.data()!);
      if (!fcmToken.isValid) {
        print('Invalid FCM token for user: $userId');
        return;
      }

      // Create notification
      final notification = AppNotification(
        id: '', // Will be set by Firestore
        title: title ?? notificationType.title,
        body: body ?? notificationType.body,
        type: notificationType.type,
        recipientId: userId,
        recipientName: '', // TODO: Get from user data
        createdAt: DateTime.now(),
        isRead: false,
        data: notificationType.notificationData,
      );

      // Save notification to database
      await createNotification(notification);

      // TODO: Send FCM message to user's device
      // This would typically be done by a server-side function
      print('Notification created for user: $userId');
    } catch (e) {
      print('Failed to send notification: $e');
    }
  }

  // Notification types for enquiry operations
  Future<void> sendAssignmentNotification({
    required String assigneeId,
    required String enquiryId,
    required String enquiryTitle,
    required String assignerName,
  }) async {
    final notificationType = NotificationType.assignment(
      enquiryId: enquiryId,
      enquiryTitle: enquiryTitle,
      assignerName: assignerName,
    );

    await sendNotificationToUser(
      userId: assigneeId,
      notificationType: notificationType,
    );
  }

  Future<void> sendStatusChangeNotification({
    required String enquiryId,
    required String enquiryTitle,
    required String oldStatus,
    required String newStatus,
    required String changerName,
    required List<String> recipientIds,
  }) async {
    final notificationType = NotificationType.statusChange(
      enquiryId: enquiryId,
      enquiryTitle: enquiryTitle,
      oldStatus: oldStatus,
      newStatus: newStatus,
      changerName: changerName,
    );

    // Send to all recipients
    for (final recipientId in recipientIds) {
      await sendNotificationToUser(
        userId: recipientId,
        notificationType: notificationType,
      );
    }
  }

  Future<void> sendNewEnquiryNotification({
    required String enquiryId,
    required String enquiryTitle,
    required String customerName,
    required List<String> adminIds,
  }) async {
    final notificationType = NotificationType.newEnquiry(
      enquiryId: enquiryId,
      enquiryTitle: enquiryTitle,
      customerName: customerName,
    );

    // Send to all admins
    for (final adminId in adminIds) {
      await sendNotificationToUser(
        userId: adminId,
        notificationType: notificationType,
      );
    }
  }
}
