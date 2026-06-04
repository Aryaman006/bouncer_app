import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class D360StatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const D360StatusBadge({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.30),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label.toUpperCase(),
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          fontSize: 11,
          letterSpacing: 1.2,
          color: color,
        ),
      ),
    );
  }
}
