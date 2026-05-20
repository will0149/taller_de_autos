import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

/// Global theme for Harpy Registry.
///
/// Apply via [MaterialApp.theme]. Widgets throughout the app inherit these
/// styles automatically — avoid overriding them inline unless a specific
/// screen genuinely needs a one-off exception.
class AppTheme {
  AppTheme._();

  static const _inputRadius = BorderRadius.all(Radius.circular(30));

  static ThemeData get light {
    return ThemeData(
      colorScheme: ColorScheme.light(
        primary: AppColors.charcoal,
        secondary: AppColors.taupe,
        surface: AppColors.white,
      ),
      fontFamily: GoogleFonts.unna().fontFamily,
      scaffoldBackgroundColor: AppColors.telaWhite,
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cream.withValues(alpha: 0.3),
        labelStyle: const TextStyle(color: AppColors.charcoal),
        suffixIconColor: AppColors.taupe,
        enabledBorder: const OutlineInputBorder(
          borderRadius: _inputRadius,
          borderSide: BorderSide(color: AppColors.taupe),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: _inputRadius,
          borderSide: BorderSide(color: AppColors.charcoal, width: 2),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: _inputRadius,
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: _inputRadius,
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.charcoal,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.charcoal,
          side: const BorderSide(color: AppColors.taupe),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}
