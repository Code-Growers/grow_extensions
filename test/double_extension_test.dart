import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuDoubleExtension', () {
    group('add', () {
      test('adds doubles and returns double', () {
        expect(1.5.add(2.5), 4.0);
        expect(1.5.add(2.5), isA<double>());
        expect(1.5.add(1), 2.5);
      });
    });

    group('sub', () {
      test('subtracts doubles and returns double', () {
        expect(3.5.sub(1.5), 2.0);
        expect(3.5.sub(1.5), isA<double>());
        expect(5.5.sub(10), -4.5);
      });
    });

    group('mul', () {
      test('multiplies doubles and returns double', () {
        expect(2.5.mul(2), 5.0);
        expect(2.5.mul(2), isA<double>());
        expect(1.5.mul(2.0), 3.0);
      });
    });

    group('div', () {
      test('divides and returns double', () {
        expect(6.0.div(3), 2.0);
        expect(6.0.div(3), isA<double>());
        expect(7.5.div(2.5), 3.0);
      });
    });
  });
}
