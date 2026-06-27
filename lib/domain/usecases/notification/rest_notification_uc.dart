import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/datasources/remote/notification/notification_adapter.dart';
import '../../../data/entities/notification/notification_dto.dart';
import '../../logics/notification/notification_logic.dart';
import '../../states/notification/notification_state.dart';
import '../auth/rest_auth_uc.dart';

part 'rest_notification_uc.g.dart';

const _baseUrl = 'https://api.harpyregistry.com';

@Riverpod(keepAlive: true)
class RestNotificationUC extends _$RestNotificationUC {
  late final NotificationLogic _logic;

  @override
  Future<NotificationState> build() async {
    _logic = NotificationLogic(NotificationAdapter(_baseUrl));
    return NotificationState.initial();
  }

  Future<void> loadNotifications() async {
    final token = ref.read(restAuthUCProvider).value?.authToken ?? '';
    state = AsyncData(NotificationState.loading());
    try {
      final notifications = await _logic.getNotifications(token);
      state = AsyncData(NotificationState.loaded(notifications));
    } catch (_) {
      state = AsyncData(NotificationState.error('No se pudieron cargar las notificaciones.'));
    }
  }

  Future<void> markAllRead() async {
    final token = ref.read(restAuthUCProvider).value?.authToken ?? '';
    await _logic.markAllRead(token);
    final updated = (state.value?.notifications ?? [])
        .map((n) => NotificationDTO.fromJson({...n.toJson(), 'is_read': true}))
        .toList();
    state = AsyncData(
      (state.value ?? NotificationState.initial()).copyWith(notifications: updated),
    );
  }
}
