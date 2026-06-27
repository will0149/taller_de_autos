import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../data/entities/appointment/appointment_dto.dart';
import '../../../../data/entities/vehicle/vehicle_dto.dart';
import '../../../../domain/usecases/appointment/rest_appointment_uc.dart';
import '../../../../domain/usecases/auth/rest_auth_uc.dart';
import '../../../../domain/usecases/vehicle/rest_vehicle_uc.dart';
import '../../../widgets/status_badge.dart';
import '../garage/add_vehicle_page.dart';
import '../garage/vehicle_detail_page.dart';
import '../notifications/notifications_page.dart';

class CustomerHomePage extends ConsumerStatefulWidget {
  static const String routeName = 'customer-home';
  static const String routeLocation = '/customer/home';

  const CustomerHomePage({super.key});

  @override
  ConsumerState<CustomerHomePage> createState() => _CustomerHomePageState();
}

class _CustomerHomePageState extends ConsumerState<CustomerHomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(restVehicleUCProvider.notifier).loadVehicles();
      ref.read(restAppointmentUCProvider.notifier).loadAppointments();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(restAuthUCProvider).value;
    final vehicleState = ref.watch(restVehicleUCProvider).value;
    final appointmentState = ref.watch(restAppointmentUCProvider).value;

    final firstName = authState?.user?.firstName ?? 'Usuario';
    final vehicles = vehicleState?.vehicles ?? [];
    final upcoming = appointmentState?.upcomingAppointment;

    if (vehicles.isEmpty && vehicleState?.status.name == 'loaded') {
      return _EmptyGarageHome(firstName: firstName);
    }

    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: _GreetingHeader(firstName: firstName),
              ),
            ),
            if (upcoming != null)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: _UpcomingCard(appointment: upcoming),
                ),
              ),
            if (vehicles.isNotEmpty)
              SliverToBoxAdapter(
                child: _GarageSection(vehicles: vehicles),
              ),
            SliverToBoxAdapter(
              child: _PromotionsSection(),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}

class _GreetingHeader extends StatelessWidget {
  final String firstName;

  const _GreetingHeader({required this.firstName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Buenos días,',
                style: AppTypography.body(color: AppColors.textSecondary),
              ),
              Text(
                firstName,
                style: AppTypography.screenTitle(),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => context.push(NotificationsPage.routeLocation),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Center(
                  child: Text(
                    firstName.isNotEmpty
                        ? firstName.substring(0, 1).toUpperCase()
                        : 'U',
                    style: AppTypography.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: AppColors.orange,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _UpcomingCard extends StatelessWidget {
  final AppointmentDTO appointment;

  const _UpcomingCard({required this.appointment});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Wrap(
        runSpacing: 12,
        children: [
          SizedBox(
            width: double.infinity,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    appointment.vehicleName ?? '',
                    style:
                        AppTypography.cardTitle(color: AppColors.white),
                  ),
                ),
                StatusBadge.fromString(appointment.status),
              ],
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: Text(
              appointment.serviceType ?? '',
              style: AppTypography.body(color: AppColors.textMuted),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: Row(
              children: [
                const Icon(Symbols.calendar_today,
                    size: 16, color: AppColors.orange),
                const SizedBox(width: 6),
                Text(appointment.date ?? '',
                    style: AppTypography.bodyMedium(color: AppColors.white)),
                const SizedBox(width: 16),
                const Icon(Symbols.schedule,
                    size: 16, color: AppColors.orange),
                const SizedBox(width: 6),
                Text(appointment.time ?? '',
                    style: AppTypography.bodyMedium(color: AppColors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GarageSection extends StatelessWidget {
  final List<VehicleDTO> vehicles;

  const _GarageSection({required this.vehicles});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text('Mi Garage', style: AppTypography.cardTitle()),
                const Spacer(),
                TextButton(
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  onPressed: () => context.push(AddVehiclePage.routeLocation),
                  child: Text(
                    'Ver todo',
                    style: AppTypography.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.orange),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20),
              itemCount: vehicles.length + 1,
              itemBuilder: (_, i) {
                if (i == vehicles.length) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: _AddVehicleTile(),
                  );
                }
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: _GarageVehicleTile(
                    vehicle: vehicles[i],
                    onTap: () => context.push(
                      VehicleDetailPage.routeLocation,
                      extra: vehicles[i],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _GarageVehicleTile extends StatelessWidget {
  final VehicleDTO vehicle;
  final VoidCallback? onTap;

  const _GarageVehicleTile({required this.vehicle, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 158,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
                color: Color(0x1A0D1B2A), blurRadius: 12, offset: Offset(0, 4))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo
            Container(
              height: 110,
              decoration: const BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: const Center(
                child: Icon(Icons.directions_car,
                    size: 48, color: AppColors.placeholder),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Wrap(
                runSpacing: 4,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      '${vehicle.brand} ${vehicle.model}',
                      style: AppTypography.inter(
                          fontSize: 13, fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    children: [
                      _HealthDot(health: vehicle.healthStatus),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          vehicle.plate ?? '',
                          style: AppTypography.monoData(
                              fontSize: 11,
                              color: AppColors.textSecondary),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HealthDot extends StatelessWidget {
  final String? health;

  const _HealthDot({this.health});

  @override
  Widget build(BuildContext context) {
    final color = switch (health) {
      'overdue' => AppColors.healthOverdueRed,
      'due_soon' => AppColors.healthDueSoonYellow,
      _ => AppColors.healthOkGreen,
    };
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _AddVehicleTile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(AddVehiclePage.routeLocation),
      child: Container(
        width: 158,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.dividerDark, style: BorderStyle.solid),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(Icons.add, color: AppColors.orange, size: 24),
            ),
            const SizedBox(height: 10),
            Text(
              'Agregar\nvehículo',
              style: AppTypography.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _PromotionsSection extends StatelessWidget {
  final _promos = const [
    _Promo('20% off en cambio de aceite', '¡Solo este mes para todos nuestros clientes!',
        AppColors.orange),
    _Promo('Revisión de frenos gratis',
        'Con cualquier servicio de mantenimiento mayor', AppColors.teal),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('Promociones', style: AppTypography.cardTitle()),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20),
              itemCount: _promos.length,
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.only(right: 12),
                child: _PromoBanner(promo: _promos[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  final _Promo promo;

  const _PromoBanner({required this.promo});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            promo.color,
            promo.color.withValues(alpha: 0.7),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(promo.title,
              style: AppTypography.inter(
                  fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white),
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Text(promo.body,
              style: AppTypography.sublabel(color: Colors.white.withValues(alpha: 0.85)),
              maxLines: 2,
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}

class _Promo {
  final String title;
  final String body;
  final Color color;

  const _Promo(this.title, this.body, this.color);
}

// Empty garage variant ─────────────────────────────────────────────────────────

class _EmptyGarageHome extends StatelessWidget {
  final String firstName;

  const _EmptyGarageHome({required this.firstName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              _GreetingHeader(firstName: firstName),
              const Spacer(),
              Wrap(
                runSpacing: 16,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Container(
                      width: 150,
                      height: 150,
                      margin: const EdgeInsets.symmetric(horizontal: 100),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                              color: Color(0x1A0D1B2A),
                              blurRadius: 20,
                              offset: Offset(0, 8))
                        ],
                      ),
                      child: Stack(
                        children: [
                          const Center(
                            child: Icon(Symbols.garage,
                                size: 80, color: AppColors.placeholder),
                          ),
                          Positioned(
                            right: 8,
                            bottom: 8,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: AppColors.orange,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(Icons.add,
                                  size: 18, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: double.infinity,
                    child: Text(
                      'Tu garage está vacío',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      'Agrega tu primer vehículo para comenzar a llevar el historial de mantenimiento.',
                      textAlign: TextAlign.center,
                      style: AppTypography.body(color: AppColors.textSecondary),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => context.push(AddVehiclePage.routeLocation),
                      icon: const Icon(Icons.add, size: 20),
                      label: const Text('Agregar mi primer vehículo'),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        '¿Cómo funciona PitStop?',
                        style: AppTypography.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.orange),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.navy,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(Symbols.lightbulb,
                              size: 24, color: AppColors.orange),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Ve al tab "Garage" para agregar y administrar tus vehículos.',
                              style: AppTypography.body(color: AppColors.textMuted),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
