import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../domain/usecases/auth/rest_auth_uc.dart';

class MechanicProfilePage extends ConsumerWidget {
  static const String routeName = 'mechanic-profile';
  static const String routeLocation = '/mechanic/profile';

  const MechanicProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(restAuthUCProvider).value?.user;
    final firstName = user?.firstName ?? 'Mecánico';
    final email = user?.email ?? '';

    return Scaffold(
      backgroundColor: AppColors.surfaceMechanic,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Wrap(
            runSpacing: 16,
            children: [
              SizedBox(
                  width: double.infinity,
                  child: Text('Perfil', style: AppTypography.screenTitle())),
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
                          color: AppColors.navy,
                          borderRadius: BorderRadius.circular(26),
                        ),
                        child: Center(
                          child: Text(
                            firstName.isNotEmpty
                                ? firstName[0].toUpperCase()
                                : 'M',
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
                            Text(firstName, style: AppTypography.cardTitle()),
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
                          color: AppColors.navy.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('MECÁNICO',
                            style: AppTypography.eyebrow(
                                color: AppColors.navy)),
                      ),
                    ],
                  ),
                ),
              ),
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
                          icon: Symbols.settings,
                          label: 'Configuración',
                          onTap: () {}),
                      const Divider(height: 1, color: AppColors.divider),
                      _MenuRow(
                        icon: Symbols.logout,
                        label: 'Cerrar sesión',
                        color: AppColors.healthOverdueRed,
                        onTap: () =>
                            ref.read(restAuthUCProvider.notifier).logout(),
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
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: c),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: AppTypography.body(color: c))),
            Icon(Icons.chevron_right,
                size: 20, color: color ?? AppColors.placeholder),
          ],
        ),
      ),
    );
  }
}
