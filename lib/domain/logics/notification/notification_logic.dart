import '../../../data/datasources/remote/notification/notification_adapter.dart';
import '../../../data/entities/notification/notification_dto.dart';

/// Stateless logic for notification operations.
class NotificationLogic {
  final NotificationAdapter _adapter;

  NotificationLogic(this._adapter);

  Future<List<NotificationDTO>> getNotifications(String token) async {
    final raw = await _adapter.getNotifications(token);
    return raw.map(NotificationDTO.fromJson).toList();
  }

  Future<void> markAllRead(String token) async {
    await _adapter.markAllRead(token);
  }
}
