import 'package:flutter/material.dart';

/// Single source of truth for the D360 black & gold palette.
/// UI-only constants — referenced by theme files and D360 components.
class D360Colors {
  D360Colors._();

  // Dark theme
  static const Color blackBase = Color(0xFF0A0A0A);
  static const Color darkCard = Color(0xFF141414);
  static const Color darkSurfaceVariant = Color(0xFF1C1C1C);
  static const Color darkElevated = Color(0xFF242424);
  static const Color goldDark = Color(0xFFFFD700);
  static const Color goldHighlight = Color(0xFFFFE57A);
  static const Color goldPressed = Color(0xFFB8960C);
  static const Color textPrimaryDark = Color(0xFFF5F5F5);
  static const Color textSecondaryDark = Color(0xFF9E9E9E);
  static const Color dividerDark = Color(0xFF2A2A2A);

  // Light theme
  static const Color creamBase = Color(0xFFFAF8F3);
  static const Color champagne = Color(0xFFF5EFD8);
  static const Color goldLight = Color(0xFFC9960C);
  static const Color goldLightPressed = Color(0xFF8A6400);
  static const Color textPrimaryLight = Color(0xFF1A1A1A);
  static const Color textSecondaryLight = Color(0xFF6B6B6B);
  static const Color dividerLight = Color(0xFFE8E0CC);

  // Semantic (shared)
  static const Color error = Color(0xFFE53935);
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF57F17);
  static const Color info = Color(0xFF1565C0);

  // Tints / glows (ARGB with alpha)
  static const Color goldTint12 = Color(0x1FFFD700); // ~12%
  static const Color goldTint10 = Color(0x1AFFD700); // ~10%
  static const Color goldGlow = Color(0x1AFFD700);
  static const Color goldFocus20 = Color(0x33FFD700);
}
