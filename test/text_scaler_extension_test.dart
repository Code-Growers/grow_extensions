import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuTextScalerExtension', () {
    test('scaleWithNormalizedLimit scales with upper bound', () {
      const scaler = TextScaler.linear(1.0);
      final result = scaler.scaleWithNormalizedLimit(48, 1.33);
      expect(result, 48.0);
    });

    test('scaleWithNormalizedLimit limits scale factor', () {
      const scaler = TextScaler.linear(2.0);
      final result = scaler.scaleWithNormalizedLimit(48, 1.33);
      // At scale factor 2.0 (max input), output should be 48 * 1.33 = 63.84
      expect(result, closeTo(63.84, 0.01));
    });

    test('scaleWithNormalizedLimit handles scale factor below 1', () {
      const scaler = TextScaler.linear(0.5);
      final result = scaler.scaleWithNormalizedLimit(48, 1.33);
      // Below 1.0 input, should clamp to 1.0 output factor
      expect(result, 48.0);
    });
  });
}
