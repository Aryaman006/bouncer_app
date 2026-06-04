import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:d360captain/utils/d360_colors.dart';

final robotoLight = GoogleFonts.poppins(
  fontWeight: FontWeight.w300,
);

final robotoRegular = GoogleFonts.poppins(
  fontWeight: FontWeight.w400,
);

final robotoMedium = GoogleFonts.poppins(
  fontWeight: FontWeight.w500,
);

final robotoBold = GoogleFonts.poppins(
  fontWeight: FontWeight.w700,
);

/// Gold-tinted card shadow — gold glow replaces the old blue/grey shadow.
const List<BoxShadow> cardShadow = [
  BoxShadow(
    color: D360Colors.goldGlow,
    blurRadius: 8,
    spreadRadius: 1,
    offset: Offset(0, 2),
  ),
];

/// Gold-tinted search-box shadow.
const List<BoxShadow> searchBoxShadow = [
  BoxShadow(
    color: D360Colors.goldGlow,
    blurRadius: 8,
    spreadRadius: 1,
    offset: Offset(0, 3),
  ),
];
