import 'package:flutter/material.dart';

/// Central color palette for PitStop (Harpy Registry).
///
/// All colors across the app must be referenced from here.
class AppColors {
  AppColors._();

  // ── Dark surfaces (navy family) ────────────────────────────────────────────
  static const navy = Color(0xFF0D1B2A);
  static const navyRaised = Color(0xFF16263A);
  static const navyBorder = Color(0xFF25384C);

  // ── Light surfaces ─────────────────────────────────────────────────────────
  static const surfaceLight = Color(0xFFF4F6F8);
  static const surfaceMechanic = Color(0xFFECEFF2);
  static const white = Colors.white;

  // ── Primary accent ─────────────────────────────────────────────────────────
  static const orange = Color(0xFFFF6B35);
  static const orangeGlow = Color(0x80FF6B35); // rgba(255,107,53,.5)

  // ── Status / confirm accent ────────────────────────────────────────────────
  static const teal = Color(0xFF00C2CB);
  static const tealDeep = Color(0xFF06343A);

  // ── Health status ──────────────────────────────────────────────────────────
  static const healthOkGreen = Color(0xFF1FB87A);
  static const healthOkText = Color(0xFF0E7A4F);
  static const healthOkBg = Color(0x231FB87A); // rgba(31,184,122,.14)

  static const healthDueSoonYellow = Color(0xFFF5A623);
  static const healthDueSoonText = Color(0xFF9A6A00);
  static const healthDueSoonBg = Color(0x29F5A623); // rgba(245,166,35,.16)

  static const healthOverdueRed = Color(0xFFE5484D);
  static const healthOverdueText = Color(0xFFB4282D);
  static const healthOverdueBg = Color(0x24E5484D); // rgba(229,72,77,.14)

  // ── Text ───────────────────────────────────────────────────────────────────
  static const textPrimary = Color(0xFF0D1B2A);
  static const textSecondary = Color(0xFF6B7785);
  static const textMuted = Color(0xFF9AA7B4);   // body on navy
  static const textFaint = Color(0xFF7E8B99);   // section labels on navy

  // ── Dividers / borders ────────────────────────────────────────────────────
  static const divider = Color(0xFFEEF1F4);
  static const dividerDark = Color(0xFFE7EBEF);
  static const dividerDeep = Color(0xFFE3E8EC);
  static const placeholder = Color(0xFFC3CAD1);

  // ── Misc ───────────────────────────────────────────────────────────────────
  static const googleBlue = Color(0xFF4285F4);
}
