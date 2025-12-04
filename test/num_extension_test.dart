import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuNumExtension', () {
    group('add', () {
      test('adds numbers correctly', () {
        expect(1.add(1), 2);
        expect(5.add(3), 8);
        expect((-1).add(1), 0);
      });
    });

    group('sub', () {
      test('subtracts numbers correctly', () {
        expect(2.sub(1), 1);
        expect(5.sub(3), 2);
        expect(1.sub(5), -4);
      });
    });

    group('mul', () {
      test('multiplies numbers correctly', () {
        expect(2.mul(3), 6);
        expect(5.mul(0), 0);
        expect((-2).mul(3), -6);
      });
    });

    group('div', () {
      test('divides numbers correctly', () {
        expect(6.div(3), 2.0);
        expect(7.div(2), 3.5);
        expect(10.div(4), 2.5);
      });
    });

    group('gt (greater than)', () {
      test('returns true when greater', () {
        expect(2.gt(1), true);
        expect(5.gt(0), true);
      });

      test('returns false when equal or less', () {
        expect(1.gt(1), false);
        expect(1.gt(2), false);
      });
    });

    group('lt (less than)', () {
      test('returns true when less', () {
        expect(2.lt(3), true);
        expect(0.lt(1), true);
      });

      test('returns false when equal or greater', () {
        expect(3.lt(3), false);
        expect(4.lt(3), false);
      });
    });

    group('gte (greater than or equal)', () {
      test('returns true when greater or equal', () {
        expect(2.gte(1), true);
        expect(1.gte(1), true);
      });

      test('returns false when less', () {
        expect(1.gte(3), false);
      });
    });

    group('lte (less than or equal)', () {
      test('returns true when less or equal', () {
        expect(2.lte(4), true);
        expect(1.lte(1), true);
      });

      test('returns false when greater', () {
        expect(5.lte(3), false);
      });
    });

    group('eq (equal)', () {
      test('returns true when equal', () {
        expect(2.eq(2), true);
        expect(2.0.eq(2.0), true);
      });

      test('returns false when not equal', () {
        expect(2.eq(4), false);
      });
    });

    group('notEq (not equal)', () {
      test('returns true when not equal', () {
        expect(2.notEq(4), true);
      });

      test('returns false when equal', () {
        expect(2.notEq(2), false);
        expect(2.0.notEq(2.0), false);
      });
    });

    group('isEven', () {
      test('returns true for even numbers', () {
        expect(2.isEven, true);
        expect(0.isEven, true);
        expect(100.isEven, true);
      });

      test('returns false for odd numbers', () {
        expect(3.isEven, false);
        expect(1.isEven, false);
      });
    });

    group('isOdd', () {
      test('returns true for odd numbers', () {
        expect(3.isOdd, true);
        expect(1.isOdd, true);
        expect(99.isOdd, true);
      });

      test('returns false for even numbers', () {
        expect(2.isOdd, false);
        expect(0.isOdd, false);
      });
    });

    group('squared', () {
      test('returns squared value', () {
        expect(3.squared, 9);
        expect(4.squared, 16);
        expect(0.squared, 0);
        expect((-2).squared, 4);
      });
    });

    group('cubed', () {
      test('returns cubed value', () {
        expect(2.cubed, 8);
        expect(3.cubed, 27);
        expect(0.cubed, 0);
        expect((-2).cubed, -8);
      });
    });

    group('isZero', () {
      test('returns true for zero', () {
        expect(0.isZero, true);
        expect(0.0.isZero, true);
      });

      test('returns false for non-zero', () {
        expect(1.isZero, false);
        expect((-1).isZero, false);
      });
    });

    group('isNegative', () {
      test('returns true for negative numbers', () {
        expect((-1).isNegative, true);
        expect((-100).isNegative, true);
      });

      test('returns false for zero and positive numbers', () {
        expect(0.isNegative, false);
        expect(1.isNegative, false);
      });
    });

    group('isPositive', () {
      test('returns true for positive numbers', () {
        expect(1.isPositive, true);
        expect(100.isPositive, true);
      });

      test('returns false for zero and negative numbers', () {
        expect(0.isPositive, false);
        expect((-1).isPositive, false);
      });
    });
  });
}
