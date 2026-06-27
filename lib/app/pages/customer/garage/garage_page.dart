import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../domain/usecases/vehicle/rest_vehicle_uc.dart';
import '../../../widgets/vehicle_card.dart';
import 'add_vehicle_page.dart';
import 'vehicle_detail_page.dart';

class GaragePage extends ConsumerStatefulWidget {
  static const String routeName = 'customer-garage';
  static const String routeLocation = '/customer/garage';

  const GaragePage({super.key});

  @override
  ConsumerState<GaragePage> createState() => _GaragePageState();
}

class _GaragePageState extends ConsumerState<GaragePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(restVehicleUCProvider.notifier).loadVehicles(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(restVehicleUCProvider).value;
    final vehicles = state?.vehicles ?? [];
    final isLoading = state?.isLoading ?? true;

    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mi Garage', style: AppTypography.screenTitle()),
                        if (vehicles.isNotEmpty)
                          Text(
                            '${vehicles.length} ${vehicles.length == 1 ? 'vehículo' : 'vehículos'}',
                            style: AppTypography.body(color: AppColors.textSecondary),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator(color: AppColors.orange))
                  : vehicles.isEmpty
                      ? _EmptyState(
                          onAdd: () => context.push(AddVehiclePage.routeLocation),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: vehicles.length,
                          itemBuilder: (_, i) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: VehicleCard(
                              vehicle: vehicles[i],
                              onTap: () => context.push(
                                VehicleDetailPage.routeLocation,
                                extra: vehicles[i],
                              ),
                            ),
                          ),
                        ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AddVehiclePage.routeLocation),
        backgroundColor: AppColors.orange,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;

  const _EmptyState({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Wrap(
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: [
            const SizedBox(
              width: double.infinity,
              child: Icon(Symbols.garage,
                  size: 72, color: AppColors.placeholder),
            ),
            SizedBox(
              width: double.infinity,
              child: Text(
                'Tu garage está vacío',
                style: AppTypography.cardTitle(),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: Text(
                'Agrega un vehículo para comenzar a llevar su historial de servicios.',
                style: AppTypography.body(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
