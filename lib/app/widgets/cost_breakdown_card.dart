import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../../data/entities/appointment/appointment_dto.dart';

class CostBreakdownCard extends StatelessWidget {
  final AppointmentCostDTO? cost;
  final bool editable;
  final VoidCallback? onAddLine;

  const CostBreakdownCard({
    super.key,
    this.cost,
    this.editable = false,
    this.onAddLine,
  });

  @override
  Widget build(BuildContext context) {
    final labor = cost?.labor ?? [];
    final parts = cost?.parts ?? [];
    final total = cost?.total ?? 0.0;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Color(0x1A0D1B2A), blurRadius: 16, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (labor.isNotEmpty) ...[
            _SectionHeader(label: 'MANO DE OBRA'),
            ...labor.map((l) => _LineRow(line: l)),
          ],
          if (parts.isNotEmpty) ...[
            const Divider(height: 1, color: AppColors.divider),
            _SectionHeader(label: 'PIEZAS'),
            ...parts.map((p) => _LineRow(line: p)),
          ],
          if (editable)
            _AddLineButton(onTap: onAddLine),
          const Divider(height: 1, color: AppColors.divider),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total', style: AppTypography.inter(fontSize: 15, fontWeight: FontWeight.w700)),
                Text(
                  '\$${total.toStringAsFixed(2)}',
                  style: AppTypography.monoDataBold(fontSize: 19),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;

  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      child: Text(label, style: AppTypography.eyebrow()),
    );
  }
}

class _LineRow extends StatelessWidget {
  final CostLineDTO line;

  const _LineRow({required this.line});

  @override
  Widget build(BuildContext context) {
    final qty = (line.quantity ?? 1) > 1 ? ' ×${line.quantity}' : '';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              '${line.description ?? ''}$qty',
              style: AppTypography.body(),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            '\$${(line.amount ?? 0).toStringAsFixed(2)}',
            style: AppTypography.monoData(),
          ),
        ],
      ),
    );
  }
}

class _AddLineButton extends StatelessWidget {
  final VoidCallback? onTap;

  const _AddLineButton({this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            const Icon(Icons.add, size: 16, color: AppColors.orange),
            const SizedBox(width: 6),
            Text(
              'Agregar línea',
              style: AppTypography.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.orange,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
