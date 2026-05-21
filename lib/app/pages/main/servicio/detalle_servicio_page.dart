import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';

// ---------------------------------------------------------------------------
// Mock data — replace with real model/UC once the services layer is ready.
// ---------------------------------------------------------------------------

class _ServicioRealizado {
  final String categoria;
  final IconData icono;
  final List<String> items;

  const _ServicioRealizado({
    required this.categoria,
    required this.icono,
    required this.items,
  });
}

// Simulates a completed service with items from several categories.
const _mockDetalle = _MockDetalleServicio(
  clientName: 'Carlos Ramírez',
  vehicleInfo: 'Toyota Corolla 2020',
  date: '18 may 2026',
  status: 'Completado',
  statusColor: Color(0xFF4CAF50),
  servicios: [
    _ServicioRealizado(
      categoria: 'Motor y sistemas asociados',
      icono: Icons.settings_outlined,
      items: ['Cambio de aceite y filtros', 'Bujías, cables y bobinas'],
    ),
    _ServicioRealizado(
      categoria: 'Frenos',
      icono: Icons.disc_full_outlined,
      items: ['Pastillas y balatas', 'Líquido de frenos'],
    ),
    _ServicioRealizado(
      categoria: 'Suspensión y dirección',
      icono: Icons.directions_car_outlined,
      items: ['Alineación y balanceo'],
    ),
    _ServicioRealizado(
      categoria: 'Neumáticos y ruedas',
      icono: Icons.tire_repair_outlined,
      items: ['Rotación y balanceo', 'Presión y reparación de pinchazos'],
    ),
  ],
);

class _MockDetalleServicio {
  final String clientName;
  final String vehicleInfo;
  final String date;
  final String status;
  final Color statusColor;
  final List<_ServicioRealizado> servicios;

  const _MockDetalleServicio({
    required this.clientName,
    required this.vehicleInfo,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.servicios,
  });
}

// ---------------------------------------------------------------------------

class DetalleServicioPage extends StatelessWidget {
  const DetalleServicioPage({super.key});

  static const String routeName = 'detalle-servicio';
  // Relative path used in the router (nested under InicioPage).
  static const String routePath = 'servicio/detalle';
  // Full path used for navigation via context.push / context.goNamed.
  static const String routeLocation = '/home/servicio/detalle';

  @override
  Widget build(BuildContext context) {
    final detalle = _mockDetalle;

    return Scaffold(
      backgroundColor: AppColors.telaWhite,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.black),
        title: Text(
          'Detalle de servicio',
          style: GoogleFonts.unna(
            fontWeight: FontWeight.bold,
            color: AppColors.black,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Header info card
          _InfoHeader(detalle: detalle),
          const SizedBox(height: 24),

          // Section title
          Text(
            'Servicios realizados',
            style: GoogleFonts.unna(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 12),

          // Category expansion tiles
          ...detalle.servicios.map(
            (cat) => _CategoriaCard(categoria: cat),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Header info card
// ---------------------------------------------------------------------------

class _InfoHeader extends StatelessWidget {
  const _InfoHeader({required this.detalle});

  final _MockDetalleServicio detalle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          runSpacing: 12,
          children: [
            // Status badge
            SizedBox(
              width: double.infinity,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: detalle.statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    detalle.status,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: detalle.statusColor,
                    ),
                  ),
                ),
              ),
            ),
            // Info rows
            _InfoRow(icon: Icons.person_outline, text: detalle.clientName),
            _InfoRow(icon: Icons.directions_car_outlined, text: detalle.vehicleInfo),
            _InfoRow(icon: Icons.calendar_today_outlined, text: detalle.date),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.charcoal),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, color: AppColors.black),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Category expansion tile
// ---------------------------------------------------------------------------

class _CategoriaCard extends StatelessWidget {
  const _CategoriaCard({required this.categoria});

  final _ServicioRealizado categoria;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Theme(
        // Remove the default ExpansionTile dividers.
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: true,
          leading: Icon(categoria.icono, color: AppColors.charcoal, size: 22),
          title: Text(
            categoria.categoria,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: AppColors.black,
            ),
          ),
          trailing: _CountBadge(count: categoria.items.length),
          children: categoria.items
              .map(
                (item) => ListTile(
                  dense: true,
                  leading: const Icon(
                    Icons.check_circle_outline,
                    size: 18,
                    color: Color(0xFF4CAF50),
                  ),
                  title: Text(
                    item,
                    style: const TextStyle(fontSize: 13, color: AppColors.black),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '$count',
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.black,
        ),
      ),
    );
  }
}
