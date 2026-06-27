import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../domain/usecases/vehicle/rest_vehicle_uc.dart';
import '../../../widgets/pitstop_input.dart';
import 'vehicle_added_page.dart';

class AddVehiclePage extends ConsumerStatefulWidget {
  static const String routeName = 'add-vehicle';
  static const String routeLocation = '/customer/garage/add';

  const AddVehiclePage({super.key});

  @override
  ConsumerState<AddVehiclePage> createState() => _AddVehiclePageState();
}

class _AddVehiclePageState extends ConsumerState<AddVehiclePage> {
  final _formKey = GlobalKey<FormState>();
  final _brandCtrl = TextEditingController(text: 'Toyota');
  final _modelCtrl = TextEditingController(text: 'Land Cruiser');
  final _yearCtrl = TextEditingController(text: '2021');
  final _mileageCtrl = TextEditingController(text: '68420');
  final _engineCtrl = TextEditingController(text: '2.8L Turbo Diésel');
  final _vinCtrl = TextEditingController(text: 'JTEBH3FJ90X44712');
  final _plateCtrl = TextEditingController(text: 'ABC-1234');
  final _colorCtrl = TextEditingController(text: 'Plata');
  String _fuelType = 'Diésel';
  String _transmission = 'Automático';
  bool _isSaving = false;

  @override
  void dispose() {
    for (final c in [_brandCtrl, _modelCtrl, _yearCtrl, _mileageCtrl,
        _engineCtrl, _vinCtrl, _plateCtrl, _colorCtrl]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isSaving = true);

    final vehicle = await ref.read(restVehicleUCProvider.notifier).addVehicle({
      'brand': _brandCtrl.text,
      'model': _modelCtrl.text,
      'year': int.tryParse(_yearCtrl.text) ?? 0,
      'mileage_km': int.tryParse(_mileageCtrl.text) ?? 0,
      'engine': _engineCtrl.text,
      'fuel_type': _fuelType,
      'transmission': _transmission,
      'vin': _vinCtrl.text,
      'plate': _plateCtrl.text,
      'color': _colorCtrl.text,
    });

    setState(() => _isSaving = false);
    if (mounted && vehicle != null) {
      context.pushReplacement(VehicleAddedPage.routeLocation, extra: vehicle);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceLight,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        title: const Text('Agregar vehículo'),
        actions: [
          TextButton(
            onPressed: _isSaving ? null : _save,
            child: Text(
              'Guardar',
              style: AppTypography.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.orange),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            runSpacing: 14,
            children: [
              // Photo + VIN scan
              SizedBox(
                width: double.infinity,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Photo placeholder
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.dividerDark,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Symbols.add_a_photo,
                              size: 28, color: AppColors.placeholder),
                          SizedBox(height: 4),
                          Text('Foto',
                              style: TextStyle(
                                  fontSize: 11, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    // VIN scan card
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.navy,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Symbols.qr_code_scanner,
                                size: 24, color: AppColors.orange),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Escanear VIN para llenar automáticamente',
                                style: AppTypography.sublabel(
                                    color: AppColors.textMuted),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              _SectionLabel('Información del vehículo'),
              SizedBox(
                  width: double.infinity,
                  child: PitStopInput(
                    controller: _brandCtrl,
                    hint: 'Marca',
                    leadingIcon: Symbols.directions_car,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Requerido' : null,
                  )),
              SizedBox(
                  width: double.infinity,
                  child: PitStopInput(
                    controller: _modelCtrl,
                    hint: 'Modelo',
                    leadingIcon: Symbols.directions_car,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Requerido' : null,
                  )),
              SizedBox(
                  width: double.infinity,
                  child: PitStopInput(
                    controller: _yearCtrl,
                    hint: 'Año',
                    keyboardType: TextInputType.number,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Requerido' : null,
                  )),
              SizedBox(
                  width: double.infinity,
                  child: PitStopInput(
                    controller: _mileageCtrl,
                    hint: 'Kilometraje (km)',
                    leadingIcon: Symbols.speed,
                    keyboardType: TextInputType.number,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Requerido' : null,
                  )),
              SizedBox(
                  width: double.infinity,
                  child: PitStopInput(
                    controller: _engineCtrl,
                    hint: 'Motor',
                    leadingIcon: Symbols.settings,
                  )),
              SizedBox(
                width: double.infinity,
                child: _SelectRow(
                  label: 'Combustible',
                  value: _fuelType,
                  options: const ['Gasolina', 'Diésel', 'Híbrido', 'Eléctrico'],
                  onChanged: (v) => setState(() => _fuelType = v),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: _SelectRow(
                  label: 'Transmisión',
                  value: _transmission,
                  options: const ['Automático', 'Manual', 'CVT'],
                  onChanged: (v) => setState(() => _transmission = v),
                ),
              ),
              _SectionLabel('Identificación'),
              SizedBox(
                  width: double.infinity,
                  child: PitStopInput(
                    controller: _vinCtrl,
                    hint: 'VIN',
                    leadingIcon: Symbols.tag,
                    trailing: const Icon(Symbols.qr_code_scanner,
                        size: 20, color: AppColors.textSecondary),
                  )),
              SizedBox(
                  width: double.infinity,
                  child: PitStopInput(
                    controller: _plateCtrl,
                    hint: 'Placa',
                  )),
              SizedBox(
                  width: double.infinity,
                  child: PitStopInput(
                    controller: _colorCtrl,
                    hint: 'Color',
                  )),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: FilledButton(
            onPressed: _isSaving ? null : _save,
            child: _isSaving
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : const Text('Guardar vehículo'),
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;

  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(text.toUpperCase(), style: AppTypography.eyebrow()),
      ),
    );
  }
}

class _SelectRow extends StatelessWidget {
  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  const _SelectRow({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      items: options
          .map((o) => DropdownMenuItem(value: o, child: Text(o)))
          .toList(),
      onChanged: (v) => v != null ? onChanged(v) : null,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.dividerDeep),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.orange, width: 1.5),
        ),
      ),
      style: AppTypography.body(),
    );
  }
}
