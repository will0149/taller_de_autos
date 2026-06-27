import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../domain/usecases/appointment/rest_appointment_uc.dart';
import '../../../widgets/status_badge.dart';

class MechanicHistoryPage extends ConsumerWidget {
  static const String routeName = 'mechanic-history';
  static const String routeLocation = '/mechanic/history';

  const MechanicHistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appointments =
        ref.watch(restAppointmentUCProvider).value?.appointments ?? [];
    final completed = appointments.where((a) => a.status == 'completed').toList();

    return Scaffold(
      backgroundColor: AppColors.surfaceMechanic,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 16),
              child: Text('Historial', style: AppTypography.screenTitle()),
            ),
            Expanded(
              child: completed.isEmpty
                  ? Center(
                      child: Text('Sin servicios completados',
                          style: AppTypography.body(
                              color: AppColors.textSecondary)))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      itemCount: completed.length,
                      itemBuilder: (_, i) {
                        final a = completed[i];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: const [
                              BoxShadow(
                                  color: Color(0x1A0D1B2A),
                                  blurRadius: 8,
                                  offset: Offset(0, 2))
                            ],
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(a.customerName ?? '—',
                                        style: AppTypography.cardTitle()),
                                    Text(
                                      '${a.vehicleName ?? ''} · ${a.date ?? ''}',
                                      style: AppTypography.body(
                                          color: AppColors.textSecondary),
                                    ),
                                    Text(a.serviceType ?? '',
                                        style: AppTypography.sublabel()),
                                  ],
                                ),
                              ),
                              StatusBadge.fromString(a.status),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
