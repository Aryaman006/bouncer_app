import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:d360captain/theme/custom_theme_colors.dart';
import 'package:d360captain/utils/d360_colors.dart';

ThemeData light = ThemeData(
  useMaterial3: false,
  fontFamily: GoogleFonts.poppins().fontFamily,
  primaryColor: D360Colors.goldLight,
  // primaryColorLight = gold — matches User app so every widget that reads
  // primaryColorLight for tab indicators, icons and labels renders gold.
  primaryColorLight: D360Colors.goldLight,
  primaryColorDark: D360Colors.goldLightPressed,
  scaffoldBackgroundColor: D360Colors.creamBase,
  cardColor: Colors.white,
  shadowColor: const Color(0x1AC9960C),
  canvasColor: Colors.white,
  secondaryHeaderColor: D360Colors.textSecondaryLight,
  disabledColor: const Color(0xFFB8B0A0),
  brightness: Brightness.light,
  hintColor: D360Colors.textSecondaryLight,
  focusColor: D360Colors.champagne,
  hoverColor: const Color(0xFFFBF8EF),
  dividerColor: D360Colors.dividerLight,
  extensions: <ThemeExtension<CustomThemeColors>>[
    CustomThemeColors.light(),
  ],
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: D360Colors.goldLight),
  ),
  colorScheme: const ColorScheme.light(
    primary: D360Colors.goldLight,
    secondary: D360Colors.goldLight,
    onSecondary: Color(0xFFE8C870),
    tertiary: Color(0xFFD35221),
    onSecondaryContainer: D360Colors.success,
    error: D360Colors.error,
    onPrimary: Colors.white,
  ).copyWith(surface: const Color(0xFFFCFAF6)),
  timePickerTheme: const TimePickerThemeData(
    hourMinuteTextColor: Color(0xFF1A1A1A),
  ),
  datePickerTheme: const DatePickerThemeData(),
  dividerTheme: const DividerThemeData(thickness: 0.5),
);
