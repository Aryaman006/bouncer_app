import 'package:flutter/material.dart';

/// Reusable gradients for the D360 premium black & gold look.
class D360Gradients {
  D360Gradients._();

  static const LinearGradient gold = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFE57A), Color(0xFFFFD700), Color(0xFFB8960C)],
    stops: [0.0, 0.55, 1.0],
  );

  static const LinearGradient goldSheen = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0x33FFFFFF), Color(0x00FFFFFF), Color(0x1A000000)],
    stops: [0.0, 0.5, 1.0],
  );

  static const LinearGradient darkSurface = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1A1A1A), Color(0xFF121212)],
  );
}
