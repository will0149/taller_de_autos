import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';

enum AppStepState { done, current, upcoming }

class StepItem {
  final String title;
  final String? subtitle;
  final AppStepState stepState;
  final IconData? icon;

  const StepItem({
    required this.title,
    this.subtitle,
    required this.stepState,
    this.icon,
  });
}

class StatusStepper extends StatelessWidget {
  final List<StepItem> steps;

  const StatusStepper({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(steps.length, (i) {
        final step = steps[i];
        final isLast = i == steps.length - 1;
        return _StepRow(step: step, isLast: isLast);
      }),
    );
  }
}

class _StepRow extends StatelessWidget {
  final StepItem step;
  final bool isLast;

  const _StepRow({required this.step, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 22,
          child: Column(
            children: [
              _StepDot(step: step),
              if (!isLast)
                Container(
                  width: 2,
                  height: 36,
                  color: step.stepState == AppStepState.done
                      ? AppColors.healthOkGreen
                      : AppColors.dividerDeep,
                ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Wrap(
              runSpacing: 2,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    step.title,
                    style: AppTypography.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: step.stepState == AppStepState.upcoming
                          ? AppColors.textMuted
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
                if (step.subtitle != null)
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      step.subtitle!,
                      style: AppTypography.sublabel(
                        color: step.stepState == AppStepState.upcoming
                            ? AppColors.textFaint
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StepDot extends StatelessWidget {
  final StepItem step;

  const _StepDot({required this.step});

  @override
  Widget build(BuildContext context) {
    switch (step.stepState) {
      case AppStepState.done:
        return Container(
          width: 22,
          height: 22,
          decoration: const BoxDecoration(
            color: AppColors.healthOkGreen,
            shape: BoxShape.circle,
          ),
          child: const Icon(Symbols.check, size: 14, color: Colors.white),
        );

      case AppStepState.current:
        return Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: AppColors.orange,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.orange.withValues(alpha: 0.16),
                blurRadius: 0,
                spreadRadius: 4,
              ),
            ],
          ),
          child: Icon(
            step.icon ?? Symbols.build,
            size: 12,
            color: Colors.white,
          ),
        );

      case AppStepState.upcoming:
        return Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.dividerDeep, width: 2),
          ),
        );
    }
  }
}
