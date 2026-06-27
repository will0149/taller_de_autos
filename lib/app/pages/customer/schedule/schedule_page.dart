import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../domain/usecases/appointment/rest_appointment_uc.dart';
import '../../../../domain/usecases/vehicle/rest_vehicle_uc.dart';
import '../../../widgets/service_chip.dart';

class SchedulePage extends ConsumerStatefulWidget {
  static const String routeName = 'customer-schedule';
  static const String routeLocation = '/customer/schedule';

  const SchedulePage({super.key});

  @override
  ConsumerState<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends ConsumerState<SchedulePage> {
  int _step = 0;
  String? _selectedVehicleId;
  String? _selectedService;
  int? _selectedDay;
  String? _selectedTime;
  final _notesCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(
        () => ref.read(restVehicleUCProvider.notifier).loadVehicles());
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_step < 4) {
      setState(() => _step++);
    } else {
      _confirm();
    }
  }

  Future<void> _confirm() async {
    await ref.read(restAppointmentUCProvider.notifier).createAppointment({
      'vehicle_id': _selectedVehicleId,
      'service_type': _selectedService,
      'date': 'Jul $_selectedDay, 2026',
      'time': _selectedTime,
      'notes': _notesCtrl.text,
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡Cita confirmada!')),
      );
      context.go('/customer/home');
    }
  }

  bool get _canContinue {
    switch (_step) {
      case 0:
        return _selectedVehicleId != null;
      case 1:
        return _selectedService != null;
      case 2:
        return _selectedDay != null && _selectedTime != null;
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: _step == 0 ? () => context.pop() : () => setState(() => _step--),
        ),
        title: const Text('Nueva cita'),
      ),
      body: Column(
        children: [
          _ProgressBar(current: _step, total: 5),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: _buildStep(),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: FilledButton(
            onPressed: _canContinue ? _next : null,
            child: Text(_step == 4 ? 'Confirmar cita' : 'Continuar'),
          ),
        ),
      ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0:
        return _StepVehicle(
          selectedId: _selectedVehicleId,
          onSelect: (id) => setState(() => _selectedVehicleId = id),
        );
      case 1:
        return _StepServiceType(
          selected: _selectedService,
          onSelect: (s) => setState(() => _selectedService = s),
        );
      case 2:
        return _StepDateTime(
          selectedDay: _selectedDay,
          selectedTime: _selectedTime,
          onDaySelect: (d) => setState(() => _selectedDay = d),
          onTimeSelect: (t) => setState(() => _selectedTime = t),
        );
      case 3:
        return _StepNotes(controller: _notesCtrl);
      case 4:
        return _StepSummary(
          vehicleId: _selectedVehicleId,
          service: _selectedService,
          day: _selectedDay,
          time: _selectedTime,
          notes: _notesCtrl.text,
        );
      default:
        return const SizedBox();
    }
  }
}

class _ProgressBar extends StatelessWidget {
  final int current;
  final int total;

  const _ProgressBar({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: List.generate(total, (i) {
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: i < total - 1 ? 4 : 0),
              decoration: BoxDecoration(
                color: i <= current ? AppColors.orange : AppColors.dividerDark,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _StepVehicle extends ConsumerWidget {
  final String? selectedId;
  final ValueChanged<String> onSelect;

  const _StepVehicle({this.selectedId, required this.onSelect});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicles = ref.watch(restVehicleUCProvider).value?.vehicles ?? [];

    return Wrap(
      runSpacing: 12,
      children: [
        SizedBox(
          width: double.infinity,
          child: Text('Selecciona un vehículo', style: AppTypography.cardTitle()),
        ),
        ...vehicles.map((v) {
          final isSelected = v.id == selectedId;
          return SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: () => onSelect(v.id ?? ''),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.navy : AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected ? AppColors.navy : AppColors.dividerDark,
                    width: isSelected ? 2 : 1,
                  ),
                  boxShadow: isSelected
                      ? null
                      : [
                          const BoxShadow(
                              color: Color(0x1A0D1B2A),
                              blurRadius: 12,
                              offset: Offset(0, 2))
                        ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.directions_car,
                        color:
                            isSelected ? AppColors.white : AppColors.placeholder,
                        size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${v.brand} ${v.model}',
                              style: AppTypography.cardTitle(
                                  color: isSelected
                                      ? AppColors.white
                                      : AppColors.textPrimary)),
                          Text('${v.year} · ${v.plate}',
                              style: AppTypography.monoData(
                                  color: isSelected
                                      ? AppColors.textMuted
                                      : AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    if (isSelected)
                      const Icon(Symbols.check_circle,
                          color: AppColors.teal, size: 22),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _StepServiceType extends StatelessWidget {
  final String? selected;
  final ValueChanged<String> onSelect;

  const _StepServiceType({this.selected, required this.onSelect});

  static const _services = [
    'Cambio de aceite',
    'Mantenimiento',
    'Frenos',
    'Eléctrico',
    'AC',
    'Llantas',
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 12,
      children: [
        SizedBox(
          width: double.infinity,
          child: Text('Tipo de servicio', style: AppTypography.cardTitle()),
        ),
        SizedBox(
          width: double.infinity,
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _services
                .map((s) => ServiceChip(
                      label: s,
                      selected: s == selected,
                      onTap: () => onSelect(s),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _StepDateTime extends StatelessWidget {
  final int? selectedDay;
  final String? selectedTime;
  final ValueChanged<int> onDaySelect;
  final ValueChanged<String> onTimeSelect;

  static const _timeSlots = ['8:00 AM', '9:30 AM', '11:00 AM', '2:00 PM'];

  const _StepDateTime({
    this.selectedDay,
    this.selectedTime,
    required this.onDaySelect,
    required this.onTimeSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 20,
      children: [
        SizedBox(
          width: double.infinity,
          child: Text('Fecha y hora', style: AppTypography.cardTitle()),
        ),

        // Mini calendar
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.chevron_left, color: AppColors.textSecondary),
                    const Spacer(),
                    Text('Julio 2026', style: AppTypography.cardTitle()),
                    const Spacer(),
                    const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: ['L', 'M', 'X', 'J', 'V', 'S', 'D']
                      .map((d) => Expanded(
                            child: Center(
                              child: Text(d,
                                  style: AppTypography.eyebrow()),
                            ),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 8),
                Wrap(
                  children: List.generate(31, (i) {
                    final day = i + 1;
                    final isSelected = day == selectedDay;
                    return SizedBox(
                      width: (MediaQuery.of(context).size.width - 72) / 7,
                      height: 36,
                      child: GestureDetector(
                        onTap: () => onDaySelect(day),
                        child: Container(
                          margin: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.orange : null,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              '$day',
                              style: AppTypography.inter(
                                fontSize: 13,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w400,
                                color: isSelected
                                    ? AppColors.white
                                    : AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),

        // Time slots
        SizedBox(
          width: double.infinity,
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _timeSlots.map((t) {
              final isSelected = t == selectedTime;
              return GestureDetector(
                onTap: () => onTimeSelect(t),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.navy : AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: isSelected
                            ? AppColors.navy
                            : AppColors.dividerDark),
                    boxShadow: isSelected
                        ? null
                        : [
                            const BoxShadow(
                                color: Color(0x1A0D1B2A),
                                blurRadius: 8,
                                offset: Offset(0, 2))
                          ],
                  ),
                  child: Text(
                    t,
                    style: AppTypography.monoData(
                        color: isSelected
                            ? AppColors.white
                            : AppColors.textPrimary),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _StepNotes extends StatelessWidget {
  final TextEditingController controller;

  const _StepNotes({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 12,
      children: [
        SizedBox(
          width: double.infinity,
          child: Text('Notas adicionales (opcional)', style: AppTypography.cardTitle()),
        ),
        SizedBox(
          width: double.infinity,
          child: TextField(
            controller: controller,
            maxLines: 5,
            decoration: InputDecoration(
              hintText: 'Describe cualquier detalle adicional sobre el servicio...',
              hintStyle: AppTypography.body(color: AppColors.placeholder),
              filled: true,
              fillColor: AppColors.white,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.dividerDeep),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.orange, width: 1.5),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StepSummary extends StatelessWidget {
  final String? vehicleId;
  final String? service;
  final int? day;
  final String? time;
  final String notes;

  const _StepSummary({
    this.vehicleId,
    this.service,
    this.day,
    this.time,
    this.notes = '',
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 16,
      children: [
        SizedBox(
          width: double.infinity,
          child: Text('Resumen de tu cita', style: AppTypography.cardTitle()),
        ),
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
              runSpacing: 12,
              children: [
                _SummaryRow(icon: Symbols.directions_car, label: 'Vehículo',
                    value: vehicleId ?? '—'),
                _SummaryRow(icon: Symbols.build, label: 'Servicio',
                    value: service ?? '—'),
                _SummaryRow(icon: Symbols.calendar_today, label: 'Fecha',
                    value: day != null ? 'Jul $day, 2026' : '—'),
                _SummaryRow(icon: Symbols.schedule, label: 'Hora',
                    value: time ?? '—'),
                if (notes.isNotEmpty)
                  _SummaryRow(icon: Symbols.notes, label: 'Notas', value: notes),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _SummaryRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.orange),
          const SizedBox(width: 12),
          Text(label, style: AppTypography.body(color: AppColors.textSecondary)),
          const Spacer(),
          Text(value, style: AppTypography.bodyMedium()),
        ],
      ),
    );
  }
}
