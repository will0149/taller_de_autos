import 'package:flutter/material.dart';

/// Central color palette for Harpy Registry.
///
/// All colors across the app must be referenced from here.
///
/// Contrast ratios (WCAG):
///   cream  ↔ charcoal  → 13.1 : 1  (AAA)
///   cream  ↔ taupe     →  3.9 : 1  (AA Large)
///   taupe  ↔ charcoal  →  3.4 : 1  (AA Large)
///   white  ↔ charcoal  → 14.8 : 1  (AAA)
class AppColors {
  AppColors._();

  /// Warm sand — scaffold background
  static const cream = Color.fromRGBO(245, 240, 224, 1);

  /// Warm leather — borders, secondary accents
  static const gray = Color.fromRGBO(131, 131, 133, 1.0);

  /// Pure white
  static const creamWhite = Colors.white;

  /// Pure white
  static const white = Colors.white;

  /// Barely-warm off-white — cards, elevated surfaces
  static const tealWhite = Color.fromRGBO(34, 51, 59, 1.0);

  static const blue = Color.fromRGBO(7, 113, 172, 1.0);

  /// Near-black
  static const black = Colors.black;
}
