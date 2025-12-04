import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuKotlinStyleExtension', () {
    group('let', () {
      test('invokes function on non-null value', () {
        expect(1.let((value) => value + 1), 2);
        expect('hello'.let((value) => value.length), 5);
      });

      test('returns null on null value', () {
        const int? nullValue = null;
        expect(nullValue.let((value) => value + 1), null);
      });
    });

    group('apply', () {
      test('invokes function and returns original object', () {
        var sideEffect = 0;
        final result = 5.apply((value) => sideEffect = value);
        expect(result, 5);
        expect(sideEffect, 5);
      });

      test('returns null on null value', () {
        const int? nullValue = null;
        var called = false;
        final result = nullValue.apply((value) => called = true);
        expect(result, null);
        expect(called, false);
      });
    });

    group('also', () {
      test('invokes function with value and returns original', () {
        var captured = 0;
        final result = 5.also((value) => captured = value ?? 0);
        expect(result, 5);
        expect(captured, 5);
      });

      test('invokes function on null value and returns null', () {
        const int? nullValue = null;
        var captured = -1;
        final result = nullValue.also((value) => captured = value ?? 0);
        expect(result, null);
        expect(captured, 0);
      });
    });

    group('run', () {
      test('invokes function and returns result on non-null', () {
        expect(1.run(() => 'Meeeoow'), 'Meeeoow');
        expect(5.run(() => 42), 42);
      });

      test('returns null on null value', () {
        const int? nullValue = null;
        expect(nullValue.run(() => 'Puuurr'), null);
      });
    });
  });
}
