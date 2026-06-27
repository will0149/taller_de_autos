import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../data/entities/vehicle/vehicle_dto.dart';
import '../../../widgets/health_badge.dart';
import '../schedule/schedule_page.dart';

class VehicleDetailPage extends StatelessWidget {
  static const String routeName = 'vehicle-detail';
  static const String routeLocation = '/customer/garage/vehicle';

  const VehicleDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vehicle = GoRouterState.of(context).extra as VehicleDTO?;

    if (vehicle == null) {
      return const Scaffold(body: Center(child: Text('Vehículo no encontrado')));
    }

    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.surfaceLight,
            elevation: 0,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new),
              onPressed: () => context.pop(),
            ),
            title: const Text('Vehículo'),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () {},
              ),
            ],
            expandedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    color: AppColors.surfaceMechanic,
                    child: const Center(
                      child: Icon(Icons.directions_car,
                          size: 80, color: AppColors.placeholder),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    child: HealthBadge.fromString(vehicle.healthStatus),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Wrap(
                runSpacing: 16,
                children: [
                  // Title
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${vehicle.brand ?? ''} ${vehicle.model ?? ''}',
                          style: AppTypography.screenTitle(),
                        ),
                        Text(
                          '${vehicle.year ?? ''} · ${vehicle.plate ?? ''}',
                          style: AppTypography.monoData(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),

                  // Spec card
                  SizedBox(
                    width: double.infinity,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: const [
                          BoxShadow(
                              color: Color(0x1A0D1B2A),
                              blurRadius: 16,
                              offset: Offset(0, 4))
                        ],
                      ),
                      child: Wrap(
                        children: [
                          _SpecRow(
                              icon: Symbols.settings,
                              label: 'Motor',
                              value: vehicle.engine ?? '—'),
                          const Divider(height: 1, color: AppColors.divider),
                          _SpecRow(
                              icon: Symbols.speed,
                              label: 'Kilometraje',
                              value: '${vehicle.mileageKm?.toString() ?? '—'} km',
                              mono: true),
                          const Divider(height: 1, color: AppColors.divider),
                          _SpecRow(
                              icon: Symbols.tag,
                              label: 'VIN',
                              value: vehicle.vin != null
                                  ? '${vehicle.vin!.substring(0, 7)}...${vehicle.vin!.substring(vehicle.vin!.length - 4)}'
                                  : '—',
                              mono: true),
                          const Divider(height: 1, color: AppColors.divider),
                          _SpecRow(
                              icon: Symbols.local_gas_station,
                              label: 'Combustible',
                              value: vehicle.fuelType ?? '—'),
                          const Divider(height: 1, color: AppColors.divider),
                          _SpecRow(
                              icon: Symbols.manufacturing,
                              label: 'Transmisión',
                              value: vehicle.transmission ?? '—'),
                          const Divider(height: 1, color: AppColors.divider),
                          _SpecRow(
                              icon: Symbols.calendar_today,
                              label: 'Último servicio',
                              value: vehicle.lastServiceDate ?? '—'),
                        ],
                      ),
                    ),
                  ),

                  // CTA
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => context.push(SchedulePage.routeLocation),
                      style: FilledButton.styleFrom(backgroundColor: AppColors.navy),
                      icon: const Icon(Symbols.calendar_add_on, size: 20),
                      label: const Text('Agendar servicio'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool mono;

  const _SpecRow({
    required this.icon,
    required this.label,
    required this.value,
    this.mono = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.orange),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label,
                style: AppTypography.body(color: AppColors.textSecondary)),
          ),
          Text(
            value,
            style: mono
                ? AppTypography.monoData()
                : AppTypography.bodyMedium(),
          ),
        ],
      ),
    );
  }
}
