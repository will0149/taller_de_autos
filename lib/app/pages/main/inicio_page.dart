import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../domain/usecases/auth/rest_auth_uc.dart';

class InicioPage extends ConsumerWidget {
  const InicioPage({super.key});

  static const String routeName = 'inicio';
  static const String routeLocation = '/home';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(restAuthUCProvider).value;
    final firstName = authState?.user?.firstName ?? 'usuario';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: Text(
          'Harpy Registry',
          style: GoogleFonts.unna(
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppColors.charcoal),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Wrap(
          runSpacing: 24,
          children: [
            // Greeting
            Text(
              'Buen día, $firstName',
              style: GoogleFonts.unna(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),

            // Summary stats
            SizedBox(
              width: double.infinity,
              child: Row(
                children: [
                  Expanded(child: _StatCard(icon: Icons.people_outline, label: 'Clientes', value: '—')),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(icon: Icons.directions_car_outlined, label: 'Vehículos', value: '—')),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(icon: Icons.build_outlined, label: 'Servicios', value: '—')),
                ],
              ),
            ),

            // Recent activity
            Text(
              'Actividad reciente',
              style: GoogleFonts.unna(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            const _EmptyState(
              icon: Icons.inbox_outlined,
              message: 'Sin actividad reciente',
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          children: [
            Icon(icon, color: AppColors.charcoal, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 11, color: AppColors.charcoal),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Column(
          children: [
            Icon(icon, size: 48, color: AppColors.taupe),
            const SizedBox(height: 12),
            Text(
              message,
              style: const TextStyle(color: AppColors.charcoal),
            ),
          ],
        ),
      ),
    );
  }
}
