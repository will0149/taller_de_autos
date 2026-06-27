import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../data/entities/vehicle/vehicle_dto.dart';
import 'health_badge.dart';

class VehicleCard extends StatelessWidget {
  final VehicleDTO vehicle;
  final VoidCallback? onTap;

  const VehicleCard({super.key, required this.vehicle, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A0D1B2A),
              blurRadius: 16,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            _VehiclePhoto(photoUrl: vehicle.photoUrl),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Wrap(
                  runSpacing: 4,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        '${vehicle.brand ?? ''} ${vehicle.model ?? ''}',
                        style: AppTypography.cardTitle(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        '${vehicle.trim ?? ''} · ${vehicle.year ?? ''}',
                        style: AppTypography.sublabel(),
                        maxLines: 1,
                      ),
                    ),
                    Row(
                      children: [
                        _PlatePill(plate: vehicle.plate ?? ''),
                        const SizedBox(width: 8),
                        HealthBadge.fromString(vehicle.healthStatus),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 14),
              child: Icon(Icons.chevron_right, color: AppColors.placeholder, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

class _VehiclePhoto extends StatelessWidget {
  final String? photoUrl;

  const _VehiclePhoto({this.photoUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      height: 88,
      decoration: const BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.horizontal(left: Radius.circular(16)),
      ),
      child: photoUrl != null
          ? ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
              child: Image.network(photoUrl!, fit: BoxFit.cover),
            )
          : const Center(
              child: Icon(Icons.directions_car, size: 36, color: AppColors.placeholder),
            ),
    );
  }
}

class _PlatePill extends StatelessWidget {
  final String plate;

  const _PlatePill({required this.plate});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.dividerDark),
      ),
      child: Text(plate, style: AppTypography.monoData(fontSize: 11)),
    );
  }
}
