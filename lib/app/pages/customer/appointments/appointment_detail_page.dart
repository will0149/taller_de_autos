import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../data/entities/appointment/appointment_dto.dart';
import '../../../widgets/cost_breakdown_card.dart';
import '../../../widgets/status_badge.dart';
import '../../../widgets/status_stepper.dart';

class AppointmentDetailPage extends StatelessWidget {
  static const String routeName = 'appointment-detail';
  static const String routeLocation = '/customer/appointment';

  const AppointmentDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appointment = GoRouterState.of(context).extra as AppointmentDTO?;

    if (appointment == null) {
      return const Scaffold(body: Center(child: Text('Cita no encontrada')));
    }

    final isCompleted = appointment.status == 'completed';

    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => context.pop(),
        ),
        title: const Text('Cita'),
        actions: [
          IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Wrap(
          runSpacing: 16,
          children: [
            // Vehicle header card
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
                    const Icon(Icons.directions_car,
                        color: AppColors.textMuted, size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            appointment.vehicleName ?? '—',
                            style: AppTypography.cardTitle(color: AppColors.white),
                          ),
                          Text(
                            appointment.serviceType ?? '—',
                            style: AppTypography.body(color: AppColors.textMuted),
                          ),
                        ],
                      ),
                    ),
                    StatusBadge.fromString(appointment.status),
                  ],
                ),
              ),
            ),

            // Stat tiles
            SizedBox(
              width: double.infinity,
              child: Row(
                children: [
                  Expanded(
                    child: _StatTile(
                      label: 'Entrega estimada',
                      value: appointment.estimatedPickup ?? '—',
                      icon: Symbols.schedule,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatTile(
                      label: 'Total estimado',
                      value: appointment.cost?.total != null
                          ? '\$${appointment.cost!.total!.toStringAsFixed(2)}'
                          : '—',
                      icon: Symbols.payments,
                      mono: true,
                    ),
                  ),
                ],
              ),
            ),

            // Status stepper
            SizedBox(
              width: double.infinity,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x1A0D1B2A),
                        blurRadius: 12,
                        offset: Offset(0, 2))
                  ],
                ),
                child: StatusStepper(
                  steps: _buildSteps(appointment.status),
                ),
              ),
            ),

            // Mechanic notes
            if (appointment.mechanicNotes != null)
              SizedBox(
                width: double.infinity,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                          color: Color(0x1A0D1B2A),
                          blurRadius: 12,
                          offset: Offset(0, 2))
                    ],
                  ),
                  child: Wrap(
                    runSpacing: 8,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Text('Notas del mecánico',
                            style: AppTypography.eyebrow()),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: Text(appointment.mechanicNotes!,
                            style: AppTypography.body()),
                      ),
                    ],
                  ),
                ),
              ),

            // Cost breakdown
            if (appointment.cost != null)
              SizedBox(
                width: double.infinity,
                child: CostBreakdownCard(cost: appointment.cost),
              ),

            // Rating prompt
            if (isCompleted)
              SizedBox(
                width: double.infinity,
                child: _RatingPrompt(rating: appointment.rating),
              ),

            // Contact footer
            SizedBox(
              width: double.infinity,
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {},
                      style:
                          FilledButton.styleFrom(backgroundColor: AppColors.navy),
                      icon: const Icon(Symbols.call, size: 20),
                      label: const Text('Contactar taller'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.dividerDark),
                    ),
                    child: const Icon(Symbols.chat, color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  List<StepItem> _buildSteps(String? status) {
    final steps = [
      ('Agendado', 'Jul 2, 9:30 AM', 'scheduled', Symbols.calendar_today),
      ('En proceso', 'Trabajando ahora', 'in_repair', Symbols.build),
      ('Listo', 'Por recoger', 'ready', Symbols.check_circle),
      ('Completado', null, 'completed', Symbols.star),
    ];

    final currentIdx = switch (status) {
      'scheduled' || 'received' || 'diagnosing' => 0,
      'in_repair' => 1,
      'ready' => 2,
      'completed' => 3,
      _ => 0,
    };

    return steps.asMap().entries.map((e) {
      final i = e.key;
      final s = e.value;
      final stepState = i < currentIdx
          ? AppStepState.done
          : i == currentIdx
              ? AppStepState.current
              : AppStepState.upcoming;
      return StepItem(
        title: s.$1,
        subtitle: s.$2,
        stepState: stepState,
        icon: s.$4,
      );
    }).toList();
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final bool mono;

  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    this.mono = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
              color: Color(0x1A0D1B2A), blurRadius: 10, offset: Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.orange),
          const SizedBox(height: 8),
          Text(
            value,
            style: mono
                ? AppTypography.monoDataBold(fontSize: 16)
                : AppTypography.cardTitle(),
          ),
          const SizedBox(height: 2),
          Text(label,
              style: AppTypography.sublabel(),
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}

class _RatingPrompt extends StatefulWidget {
  final int? rating;

  const _RatingPrompt({this.rating});

  @override
  State<_RatingPrompt> createState() => _RatingPromptState();
}

class _RatingPromptState extends State<_RatingPrompt> {
  int _selected = 0;

  @override
  void initState() {
    super.initState();
    _selected = widget.rating ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.dividerDark),
      ),
      child: Wrap(
        runSpacing: 12,
        children: [
          const SizedBox(
            width: double.infinity,
            child: Text('¿Cómo fue tu experiencia?',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          ),
          SizedBox(
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (i) {
                return GestureDetector(
                  onTap: () => setState(() => _selected = i + 1),
                  child: Icon(
                    _selected > i ? Icons.star_rounded : Icons.star_border_rounded,
                    size: 36,
                    color: AppColors.healthDueSoonYellow,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
