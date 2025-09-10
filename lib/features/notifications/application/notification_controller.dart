import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../domain/notification.dart';
import '../infrastructure/notification_repo.dart';
import '../../auth/application/auth_controller.dart';

part 'notification_controller.g.dart';
part 'notification_controller.freezed.dart';

@riverpod
class NotificationController extends _$NotificationController {
  @override
  NotificationState build() {
    return const NotificationState.idle();
  }

  Future<void> initializeNotifications() async {
    state = const NotificationState.loading();

    try {
      final authState = ref.read(authControllerProvider);
      if (authState == null) {
        state = const NotificationState.failure('User not authenticated');
        return;
      }

      final repo = ref.read(notificationRepoProvider);
      
      // Get FCM token
      final token = await repo.getFCMToken();
      if (token != null) {
        await repo.saveFCMToken(authState.id, token);
      }

      state = const NotificationState.success();
    } catch (e) {
      state = NotificationState.failure('Failed to initialize notifications: $e');
    }
  }

  Future<void> markAsRead(String notificationId) async {
    try {
      final repo = ref.read(notificationRepoProvider);
      await repo.markAsRead(notificationId);
    } catch (e) {
      state = NotificationState.failure('Failed to mark notification as read: $e');
    }
  }

  Future<void> markAllAsRead() async {
    try {
      final authState = ref.read(authControllerProvider);
      if (authState == null) return;

      final repo = ref.read(notificationRepoProvider);
      await repo.markAllAsRead(authState.id);
    } catch (e) {
      state = NotificationState.failure('Failed to mark all notifications as read: $e');
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    try {
      final repo = ref.read(notificationRepoProvider);
      await repo.deleteNotification(notificationId);
    } catch (e) {
      state = NotificationState.failure('Failed to delete notification: $e');
    }
  }

  void reset() {
    state = const NotificationState.idle();
  }
}

// Stream providers for real-time data
@riverpod
Stream<List<AppNotification>> userNotifications(UserNotificationsRef ref) {
  final authState = ref.watch(authControllerProvider);
  if (authState == null) {
    return Stream.value([]);
  }

  final repo = ref.watch(notificationRepoProvider);
  return repo.getUserNotifications(authState.id);
}

@riverpod
Stream<List<AppNotification>> unreadNotifications(UnreadNotificationsRef ref) {
  final authState = ref.watch(authControllerProvider);
  if (authState == null) {
    return Stream.value([]);
  }

  final repo = ref.watch(notificationRepoProvider);
  return repo.getUnreadNotifications(authState.id);
}

@riverpod
Future<int> unreadCount(UnreadCountRef ref) async {
  final unreadNotifications = await ref.watch(unreadNotificationsProvider.future);
  return unreadNotifications.length;
}

@freezed
class NotificationState with _$NotificationState {
  const factory NotificationState.idle() = _Idle;
  const factory NotificationState.loading() = _Loading;
  const factory NotificationState.success() = _Success;
  const factory NotificationState.failure(String message) = _Failure;

  const NotificationState._();

  bool get isIdle => this is _Idle;
  bool get isLoading => this is _Loading;
  bool get isSuccess => this is _Success;
  bool get isFailure => this is _Failure;

  String? get errorMessage => whenOrNull(failure: (message) => message);
}
