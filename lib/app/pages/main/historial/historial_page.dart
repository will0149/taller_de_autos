import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';

class HistorialPage extends StatelessWidget {
  const HistorialPage({super.key});

  static const String routeName = 'historial';
  static const String routeLocation = '/historial';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: Text(
          'Historial',
          style: GoogleFonts.unna(
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: AppColors.charcoal),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Date range selector
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_today_outlined, size: 16),
                    label: const Text('Fecha inicio'),
                    onPressed: () {},
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_today_outlined, size: 16),
                    label: const Text('Fecha fin'),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),

          // List area
          const Expanded(
            child: _EmptyState(),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.history, size: 56, color: AppColors.taupe),
            SizedBox(height: 16),
            Text(
              'Sin registros en el historial',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.charcoal,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Los servicios completados aparecerán aquí',
              style: TextStyle(fontSize: 13, color: AppColors.charcoal),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
