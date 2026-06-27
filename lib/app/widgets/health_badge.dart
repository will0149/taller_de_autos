import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../domain/states/vehicle/vehicle_state.dart';

class HealthBadge extends StatelessWidget {
  final VehicleHealthStatus health;

  const HealthBadge({super.key, required this.health});

  factory HealthBadge.fromString(String? raw) =>
      HealthBadge(health: (raw ?? 'ok').toHealthStatus());

  @override
  Widget build(BuildContext context) {
    final (label, icon, textColor, bgColor) = switch (health) {
      VehicleHealthStatus.ok => (
          'Al día',
          Symbols.check_circle,
          AppColors.healthOkText,
          AppColors.healthOkBg,
        ),
      VehicleHealthStatus.dueSoon => (
          'Pronto',
          Symbols.warning_rounded,
          AppColors.healthDueSoonText,
          AppColors.healthDueSoonBg,
        ),
      VehicleHealthStatus.overdue => (
          'Vencido',
          Symbols.error_rounded,
          AppColors.healthOverdueText,
          AppColors.healthOverdueBg,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: textColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTypography.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
