import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../data/entities/vehicle/vehicle_dto.dart';
import '../../../widgets/health_badge.dart';
import '../schedule/schedule_page.dart';

class VehicleAddedPage extends StatelessWidget {
  static const String routeName = 'vehicle-added';
  static const String routeLocation = '/customer/garage/added';

  const VehicleAddedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vehicle = ModalRoute.of(context)?.settings.arguments as VehicleDTO?
        ?? (GoRouterState.of(context).extra as VehicleDTO?);

    return Scaffold(
      backgroundColor: AppColors.navy,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(),

              // Teal glow + check circle
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.teal.withValues(alpha: 0.08),
                    ),
                  ),
                  Container(
                    width: 96,
                    height: 96,
                    decoration: const BoxDecoration(
                      color: AppColors.teal,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Symbols.check,
                        color: Colors.white, size: 48),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              Text(
                '¡Vehículo agregado!',
                style: AppTypography.screenTitle(color: AppColors.white),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Tu vehículo ha sido registrado. Ya puedes agendar tu primer servicio.',
                style: AppTypography.body(color: AppColors.textMuted),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 28),

              // Mini summary
              if (vehicle != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.navyRaised,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.navyBorder),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.directions_car,
                          color: AppColors.textMuted, size: 32),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${vehicle.brand} ${vehicle.model}',
                              style: AppTypography.cardTitle(
                                  color: AppColors.white),
                            ),
                            Text(
                              '${vehicle.year} · ${vehicle.plate}',
                              style: AppTypography.monoData(
                                  color: AppColors.textMuted),
                            ),
                          ],
                        ),
                      ),
                      HealthBadge.fromString(vehicle.healthStatus),
                    ],
                  ),
                ),

              const Spacer(),

              Wrap(
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => context.go(SchedulePage.routeLocation),
                      child: const Text('Agendar primer servicio'),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.white,
                        side: const BorderSide(color: AppColors.navyBorder),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        minimumSize: const Size(double.infinity, 52),
                      ),
                      onPressed: () => context.go('/customer/garage'),
                      child: const Text('Ir a mi garage'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
