import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../domain/usecases/auth/rest_auth_uc.dart';
import '../servicio/detalle_servicio_page.dart';

// ---------------------------------------------------------------------------
// Mock data — replace with real UC data once the services layer is ready.
// ---------------------------------------------------------------------------
class _ServicePreview {
  final String serviceType;
  final String clientName;
  final String vehicleInfo;
  final String date;
  final String status;
  final Color statusColor;

  const _ServicePreview({
    required this.serviceType,
    required this.clientName,
    required this.vehicleInfo,
    required this.date,
    required this.status,
    required this.statusColor,
  });
}

const _mockServices = [
  _ServicePreview(
    serviceType: 'Cambio de aceite',
    clientName: 'Carlos Ramírez',
    vehicleInfo: 'Toyota Corolla 2020',
    date: '18 may 2026',
    status: 'Completado',
    statusColor: Color(0xFF4CAF50),
  ),
  _ServicePreview(
    serviceType: 'Revisión de frenos',
    clientName: 'María López',
    vehicleInfo: 'Honda Civic 2019',
    date: '17 may 2026',
    status: 'En proceso',
    statusColor: Color(0xFFFFA726),
  ),
  _ServicePreview(
    serviceType: 'Alineación y balanceo',
    clientName: 'José Martínez',
    vehicleInfo: 'Nissan Sentra 2021',
    date: '15 may 2026',
    status: 'Pendiente',
    statusColor: Color(0xFF9E9E9E),
  ),
];

class _PromoPreview {
  final String badge;
  final String title;
  final String description;
  final String validUntil;

  const _PromoPreview({
    required this.badge,
    required this.title,
    required this.description,
    required this.validUntil,
  });
}

const _mockPromos = [
  _PromoPreview(
    badge: '20% OFF',
    title: 'Cambio de aceite',
    description: 'Incluye filtro de aceite y revisión de niveles sin costo adicional.',
    validUntil: '31 may 2026',
  ),
  _PromoPreview(
    badge: '2×1',
    title: 'Lavado completo',
    description: 'Trae tu vehículo y lleva un lavado gratis para un amigo.',
    validUntil: '25 may 2026',
  ),
  _PromoPreview(
    badge: '15% OFF',
    title: 'Revisión de frenos',
    description: 'Descuento en pastillas y discos al realizar diagnóstico con nosotros.',
    validUntil: '28 may 2026',
  ),
];

// ---------------------------------------------------------------------------

class InicioPage extends ConsumerStatefulWidget {
  const InicioPage({super.key});

  static const String routeName = 'inicio';
  static const String routeLocation = '/home';

  @override
  ConsumerState<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends ConsumerState<InicioPage> {
  final _pageController = PageController(viewportFraction: 0.92);
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Wrap(
          runSpacing: 24,
          children: [
            // Greeting
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Buen día, $firstName',
                style: GoogleFonts.unna(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
            ),

            // Last services carousel
            SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: Text(
                      'Últimos servicios',
                      style: GoogleFonts.unna(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 210,
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _mockServices.length,
                      onPageChanged: (i) => setState(() => _currentPage = i),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: _ServiceCard(service: _mockServices[index]),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Dot indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _mockServices.length,
                      (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _currentPage == i ? 20 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentPage == i
                              ? AppColors.charcoal
                              : AppColors.taupe,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Quick add actions
            SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: Text(
                      'Agregar',
                      style: GoogleFonts.unna(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        _QuickAddCard(
                          icon: Icons.garage_outlined,
                          label: 'Garaje',
                          onTap: () {},
                        ),
                        const SizedBox(width: 12),
                        _QuickAddCard(
                          icon: Icons.build_outlined,
                          label: 'Servicio',
                          onTap: () {},
                        ),
                        const SizedBox(width: 12),
                        _QuickAddCard(
                          icon: Icons.local_car_wash_outlined,
                          label: 'Lavado',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Promotions
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        'Promociones',
                        style: GoogleFonts.unna(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      ),
                    ),
                    ..._mockPromos.map((promo) => _PromoCard(promo: promo)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Promo card
// ---------------------------------------------------------------------------

class _PromoCard extends StatelessWidget {
  const _PromoCard({required this.promo});

  final _PromoPreview promo;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.charcoal,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  promo.badge,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      promo.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      promo.description,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.charcoal,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined, size: 12, color: AppColors.charcoal),
                        const SizedBox(width: 4),
                        Text(
                          'Válido hasta: ${promo.validUntil}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.charcoal,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Quick-add action card
// ---------------------------------------------------------------------------

class _QuickAddCard extends StatelessWidget {
  const _QuickAddCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 32, color: AppColors.charcoal),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Service carousel card
// ---------------------------------------------------------------------------

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service});

  final _ServicePreview service;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          runSpacing: 12,
          children: [
            // Service type + status
            Row(
              children: [
                const Icon(Icons.build_outlined, size: 18, color: AppColors.charcoal),
                Expanded(
                  child: Text(
                    service.serviceType,
                    style: GoogleFonts.unna(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: service.statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    service.status,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: service.statusColor,
                    ),
                  ),
                ),
              ],
            ),
            // Client
            Row(
              children: [
                const Icon(Icons.person_outline, size: 15, color: AppColors.charcoal),
                const SizedBox(width: 6),
                Text(
                  service.clientName,
                  style: const TextStyle(fontSize: 13, color: AppColors.charcoal),
                ),
              ],
            ),
            // Vehicle
            Row(
              children: [
                const Icon(Icons.directions_car_outlined, size: 15, color: AppColors.charcoal),
                const SizedBox(width: 6),
                Text(
                  service.vehicleInfo,
                  style: const TextStyle(fontSize: 13, color: AppColors.charcoal),
                ),
              ],
            ),
            // Date
            Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 15, color: AppColors.charcoal),
                const SizedBox(width: 6),
                Text(
                  service.date,
                  style: const TextStyle(fontSize: 13, color: AppColors.charcoal),
                ),
              ],
            ),

            // Detail button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () =>
                    context.go(DetalleServicioPage.routeLocation),
                child: const Text('Ver detalle'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

