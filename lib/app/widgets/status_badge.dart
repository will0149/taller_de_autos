import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';

enum AppointmentBadgeStatus { confirmed, inProgress, pending, ready, completed }

extension on AppointmentBadgeStatus {
  String get label {
    switch (this) {
      case AppointmentBadgeStatus.confirmed:
        return 'CONFIRMADO';
      case AppointmentBadgeStatus.inProgress:
        return 'EN PROCESO';
      case AppointmentBadgeStatus.pending:
        return 'PENDIENTE';
      case AppointmentBadgeStatus.ready:
        return 'LISTO';
      case AppointmentBadgeStatus.completed:
        return 'COMPLETADO';
    }
  }

  Color get bg {
    switch (this) {
      case AppointmentBadgeStatus.confirmed:
      case AppointmentBadgeStatus.completed:
        return AppColors.teal;
      case AppointmentBadgeStatus.inProgress:
        return AppColors.orange;
      case AppointmentBadgeStatus.pending:
        return AppColors.divider;
      case AppointmentBadgeStatus.ready:
        return AppColors.teal;
    }
  }

  Color get fg {
    switch (this) {
      case AppointmentBadgeStatus.pending:
        return AppColors.textSecondary;
      default:
        return AppColors.tealDeep;
    }
  }
}

AppointmentBadgeStatus appointmentBadgeFromString(String? status) {
  switch (status) {
    case 'in_repair':
    case 'in_progress':
    case 'diagnosing':
    case 'received':
      return AppointmentBadgeStatus.inProgress;
    case 'ready':
      return AppointmentBadgeStatus.ready;
    case 'completed':
      return AppointmentBadgeStatus.completed;
    case 'pending':
      return AppointmentBadgeStatus.pending;
    default:
      return AppointmentBadgeStatus.confirmed;
  }
}

class StatusBadge extends StatelessWidget {
  final AppointmentBadgeStatus status;

  const StatusBadge({super.key, required this.status});

  factory StatusBadge.fromString(String? status) =>
      StatusBadge(status: appointmentBadgeFromString(status));

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: status.bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.label,
        style: AppTypography.inter(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: status.fg,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
