import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../domain/usecases/auth/rest_auth_uc.dart';

class MiCuentaPage extends ConsumerWidget {
  const MiCuentaPage({super.key});

  static const String routeName = 'mi-cuenta';
  static const String routeLocation = '/cuenta';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(restAuthUCProvider).value?.user;
    final displayName = [user?.firstName, user?.lastName]
        .where((s) => s != null && s.isNotEmpty)
        .join(' ');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: Text(
          'Mi Cuenta',
          style: GoogleFonts.unna(
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Wrap(
          runSpacing: 0,
          children: [
            // Profile header
            SizedBox(
              width: double.infinity,
              child: Container(
                color: AppColors.white,
                padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppColors.cream,
                      child: Text(
                        displayName.isNotEmpty
                            ? displayName[0].toUpperCase()
                            : '?',
                        style: GoogleFonts.unna(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      displayName.isNotEmpty ? displayName : '—',
                      style: GoogleFonts.unna(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user?.email ?? '—',
                      style: const TextStyle(
                        color: AppColors.charcoal,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Divider(height: 1, color: AppColors.taupe),

            // Options list
            SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  _OptionTile(
                    icon: Icons.edit_outlined,
                    label: 'Editar perfil',
                    onTap: () {},
                  ),
                  _OptionTile(
                    icon: Icons.notifications_outlined,
                    label: 'Notificaciones',
                    onTap: () {},
                  ),
                  _OptionTile(
                    icon: Icons.description_outlined,
                    label: 'Términos y condiciones',
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const Divider(height: 1, color: AppColors.taupe),

            // Logout
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: const Text(
                    'Cerrar sesión',
                    style: TextStyle(color: Colors.red),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                  ),
                  onPressed: () => ref.read(restAuthUCProvider.notifier).logout(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.charcoal),
      title: Text(label, style: const TextStyle(color: AppColors.black)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.taupe),
      onTap: onTap,
    );
  }
}
