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
  final double subtotal;
  final String? observaciones;

  const _ServicioRealizado({
    required this.categoria,
    required this.icono,
    required this.items,
    required this.subtotal,
    this.observaciones,
  });
}

class _MockDetalleServicio {
  final String clientName;
  final String make;
  final String model;
  final int year;
  final String mileage;
  final String date;
  final String status;
  final Color statusColor;
  final String imageAsset;
  final List<_ServicioRealizado> servicios;

  const _MockDetalleServicio({
    required this.clientName,
    required this.make,
    required this.model,
    required this.year,
    required this.mileage,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.imageAsset,
    required this.servicios,
  });

  double get subtotal =>
      servicios.fold(0, (sum, s) => sum + s.subtotal);

  double get itbms => subtotal * 0.07;

  double get total => subtotal + itbms;
}

const _mockDetalle = _MockDetalleServicio(
  clientName: 'Carlos Ramírez',
  make: 'Toyota',
  model: 'Land Cruiser Prado',
  year: 2020,
  mileage: '45,000 km',
  date: '18 may 2026',
  status: 'Completado',
  statusColor: Color(0xFF4CAF50),
  imageAsset: 'assets/examples/img.png',
  servicios: [
    _ServicioRealizado(
      categoria: 'Motor y sistemas asociados',
      icono: Icons.settings_outlined,
      items: ['Cambio de aceite y filtros', 'Bujías, cables y bobinas'],
      subtotal: 85.00,
      observaciones:
          'Se recomienda cambio de correa de distribución en el próximo servicio.',
    ),
    _ServicioRealizado(
      categoria: 'Frenos',
      icono: Icons.disc_full_outlined,
      items: ['Pastillas y balatas', 'Líquido de frenos'],
      subtotal: 120.00,
      observaciones: 'Discos en buen estado, solo pastillas desgastadas.',
    ),
    _ServicioRealizado(
      categoria: 'Suspensión y dirección',
      icono: Icons.directions_car_outlined,
      items: ['Alineación y balanceo'],
      subtotal: 45.00,
    ),
    _ServicioRealizado(
      categoria: 'Neumáticos y ruedas',
      icono: Icons.tire_repair_outlined,
      items: ['Rotación y balanceo', 'Presión y reparación de pinchazos'],
      subtotal: 35.00,
      observaciones:
          'Llanta trasera derecha con desgaste irregular, revisar presión en próxima visita.',
    ),
  ],
);

// ---------------------------------------------------------------------------

String _fmt(double amount) =>
    '\$${amount.toStringAsFixed(2)}';

// ---------------------------------------------------------------------------

class DetalleServicioPage extends StatelessWidget {
  const DetalleServicioPage({super.key});

  static const String routeName = 'detalle-servicio';
  static const String routePath = 'servicio/detalle';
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
          _InfoHeader(detalle: detalle),
          const SizedBox(height: 24),

          Text(
            'Servicios realizados',
            style: GoogleFonts.unna(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 12),

          ...detalle.servicios.map((cat) => _CategoriaCard(categoria: cat)),

          const SizedBox(height: 8),

          _InvoiceSummary(detalle: detalle),

          const SizedBox(height: 24),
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
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            detalle.imageAsset,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              runSpacing: 12,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${detalle.make} ${detalle.model}',
                              style: GoogleFonts.unna(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.black,
                              ),
                            ),
                            Text(
                              '${detalle.year}',
                              style: const TextStyle(
                                  fontSize: 14, color: AppColors.charcoal),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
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
                    ],
                  ),
                ),
                const Divider(height: 1, color: AppColors.taupe),
                _InfoRow(icon: Icons.person_outline, text: detalle.clientName),
                _InfoRow(
                    icon: Icons.calendar_today_outlined, text: detalle.date),
                _InfoRow(icon: Icons.speed_outlined, text: detalle.mileage),
              ],
            ),
          ),
        ],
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
            child: Text(text,
                style:
                    const TextStyle(fontSize: 14, color: AppColors.black)),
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
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: true,
          leading:
              Icon(categoria.icono, color: AppColors.charcoal, size: 22),
          title: Text(
            categoria.categoria,
            style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: AppColors.black),
          ),
          trailing: _CountBadge(count: categoria.items.length),
          children: [
            // Service items
            ...categoria.items.map(
              (item) => ListTile(
                dense: true,
                leading: const Icon(Icons.check_circle_outline,
                    size: 18, color: Color(0xFF4CAF50)),
                title: Text(item,
                    style: const TextStyle(
                        fontSize: 13, color: AppColors.black)),
              ),
            ),

            // Observaciones
            if (categoria.observaciones != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.cream.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.taupe),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.notes_outlined,
                              size: 14, color: AppColors.charcoal),
                          SizedBox(width: 6),
                          Text(
                            'Observaciones',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.charcoal,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        categoria.observaciones!,
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.black),
                      ),
                    ],
                  ),
                ),
              ),

            // Category subtotal
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Subtotal categoría',
                      style: TextStyle(
                          fontSize: 13, color: AppColors.charcoal)),
                  Text(
                    _fmt(categoria.subtotal),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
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
            color: AppColors.black),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Invoice summary
// ---------------------------------------------------------------------------

class _InvoiceSummary extends StatelessWidget {
  const _InvoiceSummary({required this.detalle});

  final _MockDetalleServicio detalle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          runSpacing: 10,
          children: [
            SizedBox(
              width: double.infinity,
              child: Text(
                'Resumen de cobro',
                style: GoogleFonts.unna(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
            ),

            const Divider(height: 1, color: AppColors.taupe),

            // Line per category
            ...detalle.servicios.map(
              (s) => _InvoiceLine(
                label: s.categoria,
                amount: s.subtotal,
                labelStyle: const TextStyle(
                    fontSize: 13, color: AppColors.charcoal),
              ),
            ),

            const Divider(height: 1, color: AppColors.taupe),

            _InvoiceLine(
              label: 'Subtotal',
              amount: detalle.subtotal,
              labelStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black),
            ),
            _InvoiceLine(
              label: 'ITBMS (7%)',
              amount: detalle.itbms,
              labelStyle: const TextStyle(
                  fontSize: 13, color: AppColors.charcoal),
            ),

            const Divider(height: 1, thickness: 2, color: AppColors.charcoal),

            _InvoiceLine(
              label: 'Total',
              amount: detalle.total,
              labelStyle: GoogleFonts.unna(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
              amountStyle: GoogleFonts.unna(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InvoiceLine extends StatelessWidget {
  const _InvoiceLine({
    required this.label,
    required this.amount,
    required this.labelStyle,
    this.amountStyle,
  });

  final String label;
  final double amount;
  final TextStyle labelStyle;
  final TextStyle? amountStyle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(label, style: labelStyle)),
          Text(
            _fmt(amount),
            style: amountStyle ??
                const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black),
          ),
        ],
      ),
    );
  }
}
