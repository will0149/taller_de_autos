import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';

class MantenimientosPage extends StatefulWidget {
  const MantenimientosPage({super.key});

  static const String routeName = 'mantenimientos';
  static const String routeLocation = '/mantenimientos';

  @override
  State<MantenimientosPage> createState() => _MantenimientosPageState();
}

class _MantenimientosPageState extends State<MantenimientosPage> {
  int _selectedFilter = 0;

  static const _filters = ['Todos', 'Pendiente', 'En proceso', 'Completado'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: Text(
          'Mantenimientos',
          style: GoogleFonts.unna(
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.charcoal),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: List.generate(_filters.length, (index) {
                final selected = _selectedFilter == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(_filters[index]),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedFilter = index),
                    selectedColor: AppColors.cream,
                    checkmarkColor: AppColors.black,
                    labelStyle: TextStyle(
                      color: selected ? AppColors.black : AppColors.charcoal,
                      fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                    ),
                    side: BorderSide(
                      color: selected ? AppColors.charcoal : AppColors.taupe,
                    ),
                  ),
                );
              }),
            ),
          ),

          // List area
          const Expanded(
            child: _EmptyState(
              icon: Icons.build_outlined,
              message: 'Sin mantenimientos registrados',
              hint: 'Toca + para agregar un nuevo servicio',
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.charcoal,
        foregroundColor: AppColors.white,
        onPressed: () {
          // TODO: navegar a crear mantenimiento
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.message,
    this.hint,
  });

  final IconData icon;
  final String message;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: AppColors.taupe),
            const SizedBox(height: 16),
            Text(
              message,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.charcoal,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (hint != null) ...[
              const SizedBox(height: 8),
              Text(
                hint!,
                style: const TextStyle(fontSize: 13, color: AppColors.charcoal),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
