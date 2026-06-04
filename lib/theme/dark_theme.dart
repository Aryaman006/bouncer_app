import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:d360captain/theme/custom_theme_colors.dart';
import 'package:d360captain/utils/d360_colors.dart';

ThemeData dark = ThemeData(
  useMaterial3: false,
  fontFamily: GoogleFonts.poppins().fontFamily,
  primaryColor: D360Colors.goldDark,
  // primaryColorLight = gold — matches User app so every widget that reads
  // primaryColorLight for tab indicators, icons and labels renders gold.
  primaryColorLight: D360Colors.goldDark,
  primaryColorDark: D360Colors.goldPressed,
  scaffoldBackgroundColor: D360Colors.blackBase,
  cardColor: D360Colors.darkCard,
  shadowColor: D360Colors.goldGlow,
  canvasColor: D360Colors.darkSurfaceVariant,
  secondaryHeaderColor: D360Colors.textSecondaryDark,
  disabledColor: const Color(0xFF5A5A5A),
  brightness: Brightness.dark,
  hintColor: D360Colors.textSecondaryDark,
  focusColor: D360Colors.darkSurfaceVariant,
  hoverColor: D360Colors.goldFocus20,
  dividerColor: D360Colors.dividerDark,
  timePickerTheme: const TimePickerThemeData(backgroundColor: Color(0xFF1C1C1C)),
  datePickerTheme: const DatePickerThemeData(backgroundColor: Color(0xFF1C1C1C)),
  extensions: <ThemeExtension<CustomThemeColors>>[
    CustomThemeColors.dark(),
  ],
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: D360Colors.goldDark),
  ),
  colorScheme: const ColorScheme.dark(
    primary: D360Colors.goldDark,
    secondary: D360Colors.goldDark,
    onSecondary: D360Colors.goldPressed,
    onSecondaryContainer: D360Colors.success,
    tertiary: Color(0xFFFF6767),
    error: D360Colors.error,
    onPrimary: Colors.black,
  ).copyWith(surface: const Color(0xFF0D0D0D)),
  dividerTheme: const DividerThemeData(thickness: 0.5),
);
