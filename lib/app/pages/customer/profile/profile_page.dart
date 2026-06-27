import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../domain/usecases/auth/rest_auth_uc.dart';

class CustomerProfilePage extends ConsumerWidget {
  static const String routeName = 'customer-profile';
  static const String routeLocation = '/customer/profile';

  const CustomerProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(restAuthUCProvider).value;
    final user = authState?.user;
    final firstName = user?.firstName ?? 'Usuario';
    final email = user?.email ?? '';

    return Scaffold(
      backgroundColor: AppColors.surfaceLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            runSpacing: 16,
            children: [
              // Header
              SizedBox(
                width: double.infinity,
                child: Text('Perfil', style: AppTypography.screenTitle()),
              ),

              // Profile card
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
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppColors.orange,
                          borderRadius: BorderRadius.circular(26),
                        ),
                        child: Center(
                          child: Text(
                            firstName.isNotEmpty
                                ? firstName[0].toUpperCase()
                                : 'U',
                            style: AppTypography.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(firstName,
                                style: AppTypography.cardTitle()),
                            Text(email,
                                style: AppTypography.body(
                                    color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.orange.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'CLIENTE',
                          style: AppTypography.eyebrow(color: AppColors.orange),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.chevron_right,
                          color: AppColors.placeholder),
                    ],
                  ),
                ),
              ),

              // Notification preferences
              SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text('Notificaciones',
                          style: AppTypography.eyebrow()),
                    ),
                    Container(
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
                      child: const Column(
                        children: [
                          _ToggleRow(
                              label: 'Recordatorios de mantenimiento',
                              value: true),
                          Divider(height: 1, color: AppColors.divider),
                          _ToggleRow(
                              label: 'Actualizaciones de estado', value: true),
                          Divider(height: 1, color: AppColors.divider),
                          _ToggleRow(label: 'Promociones', value: false),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Menu
              SizedBox(
                width: double.infinity,
                child: Container(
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
                    children: [
                      _MenuRow(
                        icon: Symbols.history,
                        label: 'Historial de servicios',
                        onTap: () {},
                      ),
                      const Divider(height: 1, color: AppColors.divider),
                      _MenuRow(
                        icon: Symbols.credit_card,
                        label: 'Métodos de pago',
                        onTap: () {},
                      ),
                      const Divider(height: 1, color: AppColors.divider),
                      _MenuRow(
                        icon: Symbols.logout,
                        label: 'Cerrar sesión',
                        color: AppColors.healthOverdueRed,
                        onTap: () => ref
                            .read(restAuthUCProvider.notifier)
                            .logout(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToggleRow extends StatefulWidget {
  final String label;
  final bool value;

  const _ToggleRow({required this.label, required this.value});

  @override
  State<_ToggleRow> createState() => _ToggleRowState();
}

class _ToggleRowState extends State<_ToggleRow> {
  late bool _value;

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
              child: Text(widget.label, style: AppTypography.body())),
          Switch(
            value: _value,
            onChanged: (v) => setState(() => _value = v),
          ),
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const _MenuRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.textPrimary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: c),
            const SizedBox(width: 12),
            Expanded(child: Text(label,
                style: AppTypography.body(color: c))),
            Icon(Icons.chevron_right,
                size: 20, color: color ?? AppColors.placeholder),
          ],
        ),
      ),
    );
  }
}
