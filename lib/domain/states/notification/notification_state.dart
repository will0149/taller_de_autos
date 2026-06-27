import '../../../data/entities/notification/notification_dto.dart';

enum NotificationStatus { initial, loading, loaded, error }

class NotificationState {
  final NotificationStatus status;
  final List<NotificationDTO> notifications;
  final String? errorMessage;

  const NotificationState({
    required this.status,
    this.notifications = const [],
    this.errorMessage,
  });

  NotificationState copyWith({
    NotificationStatus? status,
    List<NotificationDTO>? notifications,
    String? errorMessage,
  }) {
    return NotificationState(
      status: status ?? this.status,
      notifications: notifications ?? this.notifications,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  factory NotificationState.initial() =>
      const NotificationState(status: NotificationStatus.initial);

  factory NotificationState.loading() =>
      const NotificationState(status: NotificationStatus.loading);

  factory NotificationState.loaded(List<NotificationDTO> notifications) =>
      NotificationState(status: NotificationStatus.loaded, notifications: notifications);

  factory NotificationState.error(String message) =>
      NotificationState(status: NotificationStatus.error, errorMessage: message);

  bool get isLoading => status == NotificationStatus.loading;
  bool get hasError => status == NotificationStatus.error;
  int get unreadCount => notifications.where((n) => n.isRead == false).length;
}
