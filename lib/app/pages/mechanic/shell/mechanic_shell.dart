import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';

class MechanicShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MechanicShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: _MechanicBottomNav(
        currentIndex: navigationShell.currentIndex,
        onTap: (i) => navigationShell.goBranch(
          i,
          initialLocation: i == navigationShell.currentIndex,
        ),
      ),
    );
  }
}

class _MechanicBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _MechanicBottomNav({required this.currentIndex, required this.onTap});

  static const _items = [
    _NavItem(icon: Symbols.handyman, label: 'Taller'),
    _NavItem(icon: Symbols.calendar_month, label: 'Agenda'),
    _NavItem(icon: Symbols.history, label: 'Historial'),
    _NavItem(icon: Symbols.person, label: 'Perfil'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72 + MediaQuery.of(context).padding.bottom,
      decoration: BoxDecoration(
        color: AppColors.navy,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: List.generate(_items.length, (i) {
          final active = i == currentIndex;
          final item = _items[i];
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap(i),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item.icon,
                    size: 24,
                    color: active ? AppColors.orange : AppColors.textFaint,
                    fill: active ? 1.0 : 0.0,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.label,
                    style: active
                        ? AppTypography.navLabelActive()
                        : AppTypography.navLabel(color: AppColors.textFaint),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}
