import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuStringExtension', () {
    group('isNumeric', () {
      test('returns true for numeric strings', () {
        expect('1'.isNumeric, true);
        expect('123'.isNumeric, true);
        expect('3.14'.isNumeric, true);
        expect('-42'.isNumeric, true);
        expect('0'.isNumeric, true);
      });

      test('returns false for non-numeric strings', () {
        expect('Meoww'.isNumeric, false);
        expect(''.isNumeric, false);
        expect('12abc'.isNumeric, false);
        expect('hello world'.isNumeric, false);
      });
    });

    group('capitalize', () {
      test('capitalizes first letter', () {
        expect('hello'.capitalize, 'Hello');
        expect('world'.capitalize, 'World');
      });

      test('returns empty string for empty input', () {
        expect(''.capitalize, '');
      });

      test('leaves rest of string unchanged', () {
        expect('hELLO'.capitalize, 'HELLO');
        expect('hello world'.capitalize, 'Hello world');
      });

      test('handles single character', () {
        expect('a'.capitalize, 'A');
      });
    });

    group('isGeoLocationString', () {
      test('returns true for strings with degree symbol', () {
        expect('48.8584° N, 2.2945° E'.isGeoLocationString, true);
        expect('90°'.isGeoLocationString, true);
      });

      test('returns false for strings without degree symbol', () {
        expect('Hello, world!'.isGeoLocationString, false);
        expect('48.8584 N, 2.2945 E'.isGeoLocationString, false);
      });
    });
  });
}
