import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuBoolExtension', () {
    test('not returns negated value', () {
      expect(true.not, false);
      expect(false.not, true);
    });
  });

  group('FebuNullableBoolExtension', () {
    test('nilOrFalsy returns true for null', () {
      const bool? nullValue = null;
      expect(nullValue.nilOrFalsy, true);
    });

    test('nilOrFalsy returns true for false', () {
      expect(false.nilOrFalsy, true);
    });

    test('nilOrFalsy returns false for true', () {
      expect(true.nilOrFalsy, false);
    });
  });
}
