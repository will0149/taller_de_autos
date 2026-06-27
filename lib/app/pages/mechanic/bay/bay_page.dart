import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../data/entities/appointment/appointment_dto.dart';
import '../../../../domain/usecases/appointment/rest_appointment_uc.dart';
import '../../../widgets/status_badge.dart';
import '../appointments/appointment_management_page.dart';

class BayPage extends ConsumerStatefulWidget {
  static const String routeName = 'mechanic-bay';
  static const String routeLocation = '/mechanic/bay';

  const BayPage({super.key});

  @override
  ConsumerState<BayPage> createState() => _BayPageState();
}

class _BayPageState extends ConsumerState<BayPage> {
  String _filter = 'Todos';

  @override
  void initState() {
    super.initState();
    Future.microtask(
        () => ref.read(restAppointmentUCProvider.notifier).loadAppointments());
  }

  List<AppointmentDTO> _filtered(List<AppointmentDTO> all) {
    if (_filter == 'Todos') return all;
    return all.where((a) {
      switch (_filter) {
        case 'Pendiente':
          return a.status == 'pending' || a.status == 'scheduled';
        case 'En proceso':
          return a.status == 'in_repair' ||
              a.status == 'diagnosing' ||
              a.status == 'received';
        case 'Completado':
          return a.status == 'completed';
        default:
          return true;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final appointments =
        ref.watch(restAppointmentUCProvider).value?.appointments ?? [];
    final filtered = _filtered(appointments);

    final total = appointments.length;
    final inProgress = appointments
        .where((a) => ['in_repair', 'diagnosing', 'received'].contains(a.status))
        .length;
    final completed =
        appointments.where((a) => a.status == 'completed').length;

    return Scaffold(
      backgroundColor: AppColors.surfaceMechanic,
      body: SafeArea(
        child: Column(
          children: [
            // Navy app bar
            Container(
              color: AppColors.navy,
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Viernes, 2 Jul',
                          style: AppTypography.sublabel(
                              color: AppColors.textMuted),
                        ),
                        Text('Taller de hoy',
                            style: AppTypography.screenTitle(
                                color: AppColors.white)),
                      ],
                    ),
                  ),
                  const Icon(Symbols.engineering,
                      size: 28, color: AppColors.textMuted),
                ],
              ),
            ),

            // Metrics row
            Container(
              color: AppColors.navy,
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 20),
              child: Row(
                children: [
                  Expanded(
                    child: _MetricTile(
                        label: 'Total hoy', value: '$total'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MetricTile(
                        label: 'En proceso',
                        value: '$inProgress',
                        valueColor: AppColors.orange),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MetricTile(
                        label: 'Completados',
                        value: '$completed',
                        valueColor: AppColors.teal),
                  ),
                ],
              ),
            ),

            // Filter tabs
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              child: Row(
                children: ['Todos', 'Pendiente', 'En proceso', 'Completado']
                    .map((f) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () => setState(() => _filter = f),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 7),
                              decoration: BoxDecoration(
                                color: _filter == f
                                    ? AppColors.orange
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                f,
                                style: AppTypography.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: _filter == f
                                      ? AppColors.white
                                      : AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ),
            const Divider(height: 1, color: AppColors.divider),

            // List
            Expanded(
              child: filtered.isEmpty
                  ? const Center(
                      child: Text('Sin citas en este filtro',
                          style: TextStyle(color: AppColors.textSecondary)))
                  : ListView.builder(
                      padding: const EdgeInsets.all(18),
                      itemCount: filtered.length,
                      itemBuilder: (_, i) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _AppointmentCard(
                          appointment: filtered[i],
                          onTap: () {
                            ref
                                .read(restAppointmentUCProvider.notifier)
                                .selectAppointment(filtered[i]);
                            context.push(
                              AppointmentManagementPage.routeLocation,
                              extra: filtered[i],
                            );
                          },
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _MetricTile({
    required this.label,
    required this.value,
    this.valueColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.navyRaised,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: AppTypography.metricNumber(color: valueColor),
          ),
          const SizedBox(height: 2),
          Text(label,
              style: AppTypography.sublabel(color: AppColors.textFaint),
              textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  final AppointmentDTO appointment;
  final VoidCallback onTap;

  const _AppointmentCard({required this.appointment, required this.onTap});

  Color get _accentColor {
    switch (appointment.status) {
      case 'in_repair':
      case 'diagnosing':
      case 'received':
        return AppColors.orange;
      case 'completed':
        return AppColors.teal;
      case 'ready':
        return AppColors.healthOkGreen;
      default:
        return AppColors.placeholder;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
                color: Color(0x1A0D1B2A),
                blurRadius: 10,
                offset: Offset(0, 2))
          ],
        ),
        child: Row(
          children: [
            // Status accent bar
            Container(
              width: 4,
              height: 80,
              decoration: BoxDecoration(
                color: _accentColor,
                borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(14)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Wrap(
                        runSpacing: 3,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: Text(
                              appointment.customerName ?? '—',
                              style: AppTypography.cardTitle(),
                            ),
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: Text(
                              '${appointment.vehicleName ?? ''} · ${appointment.vehiclePlate ?? ''}',
                              style: AppTypography.monoData(
                                  fontSize: 12,
                                  color: AppColors.textSecondary),
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                appointment.time ?? '',
                                style: AppTypography.monoData(
                                    fontSize: 12,
                                    color: AppColors.orange),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceLight,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  appointment.serviceType ?? '',
                                  style: AppTypography.inter(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textSecondary),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    StatusBadge.fromString(appointment.status),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
