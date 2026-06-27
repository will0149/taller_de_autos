import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../data/entities/notification/notification_dto.dart';
import '../../../../domain/usecases/notification/rest_notification_uc.dart';

class NotificationsPage extends ConsumerStatefulWidget {
  static const String routeName = 'notifications';
  static const String routeLocation = '/customer/notifications';

  const NotificationsPage({super.key});

  @override
  ConsumerState<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends ConsumerState<NotificationsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
        () => ref.read(restNotificationUCProvider.notifier).loadNotifications());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(restNotificationUCProvider).value;
    final notifications = state?.notifications ?? [];

    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        title: const Text('Notificaciones'),
        actions: [
          TextButton(
            onPressed: () =>
                ref.read(restNotificationUCProvider.notifier).markAllRead(),
            child: Text(
              'Marcar todo leído',
              style: AppTypography.inter(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.orange,
              ),
            ),
          ),
        ],
      ),
      body: notifications.isEmpty
          ? const Center(child: CircularProgressIndicator(color: AppColors.orange))
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              itemCount: notifications.length,
              itemBuilder: (_, i) {
                final n = notifications[i];
                if (i == 0 && n.type == 'maintenance') {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _FeaturedNotification(notification: n),
                  );
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _NotificationCard(notification: n),
                );
              },
            ),
    );
  }
}

class _FeaturedNotification extends StatelessWidget {
  final NotificationDTO notification;

  const _FeaturedNotification({required this.notification});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Wrap(
        runSpacing: 12,
        children: [
          SizedBox(
            width: double.infinity,
            child: Row(
              children: [
                const Icon(Symbols.oil_barrel, color: AppColors.orange, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(notification.title ?? '',
                          style:
                              AppTypography.cardTitle(color: AppColors.white)),
                      const SizedBox(height: 2),
                      Text(notification.body ?? '',
                          style: AppTypography.body(color: AppColors.textMuted),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (notification.ctaLabel != null)
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 44),
                ),
                child: Text(notification.ctaLabel!),
              ),
            ),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationDTO notification;

  const _NotificationCard({required this.notification});

  Color get _accentColor {
    switch (notification.type) {
      case 'ready':
        return AppColors.teal;
      case 'status':
      case 'maintenance':
        return AppColors.orange;
      case 'promo':
        return AppColors.healthDueSoonYellow;
      case 'overdue':
        return AppColors.healthOverdueRed;
      default:
        return AppColors.textSecondary;
    }
  }

  IconData get _icon {
    switch (notification.type) {
      case 'ready':
        return Symbols.check_circle;
      case 'status':
        return Symbols.build;
      case 'maintenance':
        return Symbols.oil_barrel;
      case 'promo':
        return Symbols.local_offer;
      case 'overdue':
        return Symbols.warning_rounded;
      default:
        return Symbols.notifications_active;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isUnread = notification.isRead == false;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: isUnread
            ? Border.all(color: _accentColor.withValues(alpha: 0.3))
            : null,
        boxShadow: const [
          BoxShadow(
              color: Color(0x1A0D1B2A), blurRadius: 10, offset: Offset(0, 2))
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _accentColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(_icon, size: 20, color: _accentColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(notification.title ?? '',
                          style: AppTypography.inter(
                              fontSize: 14,
                              fontWeight:
                                  isUnread ? FontWeight.w600 : FontWeight.w400),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ),
                    Text(notification.relativeTime ?? '',
                        style: AppTypography.sublabel()),
                  ],
                ),
                const SizedBox(height: 2),
                Text(notification.body ?? '',
                    style: AppTypography.body(color: AppColors.textSecondary),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          if (isUnread)
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(left: 8, top: 4),
              decoration: BoxDecoration(
                color: _accentColor,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
