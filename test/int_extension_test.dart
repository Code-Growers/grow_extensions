import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuIntExtension', () {
    group('add', () {
      test('adds integers and returns int', () {
        expect(1.add(2), 3);
        expect(1.add(2), isA<int>());
        expect((-5).add(10), 5);
      });
    });

    group('sub', () {
      test('subtracts integers and returns int', () {
        expect(3.sub(1), 2);
        expect(3.sub(1), isA<int>());
        expect(5.sub(10), -5);
      });
    });

    group('mul', () {
      test('multiplies integers and returns int', () {
        expect(2.mul(3), 6);
        expect(2.mul(3), isA<int>());
        expect((-2).mul(3), -6);
      });
    });

    group('div', () {
      test('divides and returns double', () {
        expect(6.div(3), 2.0);
        expect(6.div(3), isA<double>());
        expect(7.div(2), 3.5);
      });
    });

    group('intDiv', () {
      test('performs integer division and returns int', () {
        expect(7.intDiv(3), 2);
        expect(7.intDiv(3), isA<int>());
        expect(10.intDiv(3), 3);
      });
    });
  });
}
