import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../data/entities/appointment/appointment_dto.dart';
import '../../../../domain/usecases/appointment/rest_appointment_uc.dart';
import '../../../widgets/cost_breakdown_card.dart';
import '../../../widgets/pitstop_input.dart';
import '../../../widgets/service_chip.dart';

class AppointmentManagementPage extends ConsumerStatefulWidget {
  static const String routeName = 'appointment-management';
  static const String routeLocation = '/mechanic/bay/appointment';

  const AppointmentManagementPage({super.key});

  @override
  ConsumerState<AppointmentManagementPage> createState() =>
      _AppointmentManagementPageState();
}

class _AppointmentManagementPageState
    extends ConsumerState<AppointmentManagementPage> {
  late AppointmentDTO _appointment;
  late String _status;
  final _odometer = TextEditingController();
  final List<String> _services = [];
  bool _isSaving = false;

  static const _statusFlow = [
    'scheduled',
    'received',
    'diagnosing',
    'in_repair',
    'ready',
    'completed',
  ];

  static const _statusLabels = {
    'scheduled': 'Agendado',
    'received': 'Recibido',
    'diagnosing': 'Diagnóstico',
    'in_repair': 'En reparación',
    'ready': 'Listo',
    'completed': 'Completado',
  };

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final extra = GoRouterState.of(context).extra;
    if (extra is AppointmentDTO) {
      _appointment = extra;
      _status = extra.status ?? 'scheduled';
      _odometer.text = '${extra.serviceMileageKm ?? ''}';
      _services.addAll(extra.services ?? []);
    }
  }

  @override
  void dispose() {
    _odometer.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _isSaving = true);
    await ref
        .read(restAppointmentUCProvider.notifier)
        .updateStatus(_appointment.id ?? '', _status);
    await ref.read(restAppointmentUCProvider.notifier).saveMechanicRecord(
      _appointment.id ?? '',
      {
        'status': _status,
        'service_mileage_km': int.tryParse(_odometer.text),
        'services': _services,
      },
    );
    setState(() => _isSaving = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Guardado y cliente notificado')),
      );
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceMechanic,
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.white),
          onPressed: () => context.pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _appointment.customerName ?? '',
              style: AppTypography.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white),
            ),
            Text(
              '${_appointment.vehicleName ?? ''} · ${_appointment.vehiclePlate ?? ''} · ${_appointment.time ?? ''}',
              style: AppTypography.monoData(
                  fontSize: 11, color: AppColors.textMuted),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Wrap(
          runSpacing: 16,
          children: [
            // Status chips
            SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Estado', style: AppTypography.eyebrow()),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _statusFlow.map((s) {
                      return ServiceChip(
                        label: _statusLabels[s] ?? s,
                        selected: s == _status,
                        onTap: () => setState(() => _status = s),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            // Service record
            SizedBox(
              width: double.infinity,
              child: Container(
                padding: const EdgeInsets.all(16),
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
                child: Wrap(
                  runSpacing: 14,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Text('Registro de servicio',
                          style: AppTypography.eyebrow()),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          const Icon(Symbols.calendar_today,
                              size: 18, color: AppColors.orange),
                          const SizedBox(width: 10),
                          Text('Fecha del servicio:',
                              style: AppTypography.body(
                                  color: AppColors.textSecondary)),
                          const Spacer(),
                          Text(_appointment.date ?? '—',
                              style: AppTypography.bodyMedium()),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: PitStopInput(
                        controller: _odometer,
                        hint: 'Odómetro (km)',
                        leadingIcon: Symbols.speed,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Services performed
            SizedBox(
              width: double.infinity,
              child: Container(
                padding: const EdgeInsets.all(16),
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
                child: Wrap(
                  runSpacing: 10,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Text('Servicios realizados',
                          style: AppTypography.eyebrow()),
                    ),
                    ..._services.asMap().entries.map((e) => SizedBox(
                          width: double.infinity,
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(e.value,
                                    style: AppTypography.body()),
                              ),
                              IconButton(
                                onPressed: () => setState(
                                    () => _services.removeAt(e.key)),
                                icon: const Icon(Icons.close,
                                    size: 18,
                                    color: AppColors.textSecondary),
                                padding: EdgeInsets.zero,
                              ),
                            ],
                          ),
                        )),
                    SizedBox(
                      width: double.infinity,
                      child: InkWell(
                        onTap: _addService,
                        child: Row(
                          children: [
                            const Icon(Icons.add,
                                size: 16, color: AppColors.orange),
                            const SizedBox(width: 6),
                            Text(
                              'Agregar servicio',
                              style: AppTypography.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.orange,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Cost breakdown
            SizedBox(
              width: double.infinity,
              child: CostBreakdownCard(
                cost: _appointment.cost,
                editable: true,
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
          child: FilledButton.icon(
            onPressed: _isSaving ? null : _save,
            icon: _isSaving
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Symbols.send, size: 20),
            label: const Text('Guardar y notificar cliente'),
          ),
        ),
      ),
    );
  }

  void _addService() async {
    final ctrl = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Agregar servicio'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Nombre del servicio'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar')),
          TextButton(
            onPressed: () {
              if (ctrl.text.trim().isNotEmpty) {
                setState(() => _services.add(ctrl.text.trim()));
              }
              Navigator.pop(context);
            },
            child: const Text('Agregar'),
          ),
        ],
      ),
    );
    ctrl.dispose();
  }
}
