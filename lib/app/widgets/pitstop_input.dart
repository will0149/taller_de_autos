import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';

/// Unified input field following the PitStop design spec.
///
/// Use [dark] flag for navy-background screens (auth/onboarding).
class PitStopInput extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final IconData? leadingIcon;
  final Widget? trailing;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool dark;
  final bool readOnly;
  final VoidCallback? onTap;
  final void Function(String)? onChanged;

  const PitStopInput({
    super.key,
    this.controller,
    required this.hint,
    this.leadingIcon,
    this.trailing,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
    this.dark = false,
    this.readOnly = false,
    this.onTap,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final fillColor = dark ? AppColors.navyRaised : AppColors.white;
    final borderColor = dark ? AppColors.navyBorder : AppColors.dividerDeep;
    final hintColor = dark ? AppColors.textFaint : AppColors.placeholder;
    final iconColor = dark ? AppColors.textMuted : AppColors.textSecondary;

    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
      style: AppTypography.inter(
        fontSize: 14,
        color: dark ? AppColors.white : AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppTypography.inter(fontSize: 14, color: hintColor),
        filled: true,
        fillColor: fillColor,
        prefixIcon: leadingIcon != null
            ? Icon(leadingIcon, size: 20, color: iconColor)
            : null,
        suffixIcon: trailing,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.orange, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.healthOverdueRed),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.healthOverdueRed, width: 1.5),
        ),
      ),
    );
  }
}
