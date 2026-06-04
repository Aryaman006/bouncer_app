import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:d360captain/utils/d360_gradients.dart';

void main() {
  test('goldGradient runs highlight -> gold -> pressed', () {
    expect(D360Gradients.gold.colors.first, const Color(0xFFFFE57A));
    expect(D360Gradients.gold.colors.last, const Color(0xFFB8960C));
    expect(D360Gradients.gold.colors.length, 3);
  });

  test('darkSurface gradient has two stops', () {
    expect(D360Gradients.darkSurface.colors.length, 2);
    expect(D360Gradients.darkSurface.colors.first, const Color(0xFF1A1A1A));
  });

  test('goldSheen overlay starts with a white highlight', () {
    expect(D360Gradients.goldSheen.colors.first, const Color(0x33FFFFFF));
  });
}
