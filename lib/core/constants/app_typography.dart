import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography scale for PitStop.
///
/// Inter for all UI text; JetBrains Mono for numeric data (plates, VIN,
/// mileage, prices, times).
class AppTypography {
  AppTypography._();

  // ── Base families ──────────────────────────────────────────────────────────
  static TextStyle inter({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textPrimary,
    double? letterSpacing,
    double? height,
  }) =>
      GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        letterSpacing: letterSpacing,
        height: height,
      );

  static TextStyle mono({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textPrimary,
  }) =>
      GoogleFonts.jetBrainsMono(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      );

  // ── Named scale ────────────────────────────────────────────────────────────

  /// Screen hero title — 27sp, weight 800, tight tracking
  static TextStyle heroTitle({Color color = AppColors.textPrimary}) =>
      inter(fontSize: 27, fontWeight: FontWeight.w800, color: color, letterSpacing: -0.54);

  /// Page/section title — 22sp, weight 800
  static TextStyle screenTitle({Color color = AppColors.textPrimary}) =>
      inter(fontSize: 22, fontWeight: FontWeight.w800, color: color, letterSpacing: -0.44);

  /// Card title — 16sp, weight 700
  static TextStyle cardTitle({Color color = AppColors.textPrimary}) =>
      inter(fontSize: 16, fontWeight: FontWeight.w700, color: color);

  /// Body — 14sp, weight 400, line-height 1.5
  static TextStyle body({Color color = AppColors.textPrimary}) =>
      inter(fontSize: 14, fontWeight: FontWeight.w400, color: color, height: 1.5);

  /// Body medium — 14sp, weight 500
  static TextStyle bodyMedium({Color color = AppColors.textPrimary}) =>
      inter(fontSize: 14, fontWeight: FontWeight.w500, color: color);

  /// Sublabel / meta — 12sp, weight 400
  static TextStyle sublabel({Color color = AppColors.textSecondary}) =>
      inter(fontSize: 12, fontWeight: FontWeight.w400, color: color);

  /// Section eyebrow — 11sp, weight 700, uppercase, wide tracking
  static TextStyle eyebrow({Color color = AppColors.textSecondary}) =>
      inter(fontSize: 11, fontWeight: FontWeight.w700, color: color, letterSpacing: 0.55);

  /// Nav label — 10sp, weight 500
  static TextStyle navLabel({Color color = AppColors.textMuted}) =>
      inter(fontSize: 10, fontWeight: FontWeight.w500, color: color);

  /// Nav label active — 10sp, weight 600, orange
  static TextStyle navLabelActive() =>
      inter(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.orange);

  /// Big metric number — 22sp, weight 800, mono
  static TextStyle metricNumber({Color color = AppColors.textPrimary}) =>
      mono(fontSize: 22, fontWeight: FontWeight.w800, color: color);

  /// Mono data (plate, VIN, price, mileage) — 13sp, weight 400
  static TextStyle monoData({Color color = AppColors.textPrimary, double fontSize = 13}) =>
      mono(fontSize: fontSize, fontWeight: FontWeight.w400, color: color);

  /// Mono data bold
  static TextStyle monoDataBold({Color color = AppColors.textPrimary, double fontSize = 14}) =>
      mono(fontSize: fontSize, fontWeight: FontWeight.w700, color: color);
}
