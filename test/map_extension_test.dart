import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuMapExtension', () {
    group('copy', () {
      test('creates new map instance', () {
        final map = {'key': 'value'};
        final copied = map.copy();
        expect(copied, {'key': 'value'});
        expect(identical(map, copied), false);
      });
    });

    group('removeEmpty', () {
      test('removes null and empty string values', () {
        final map = <String, String?>{
          'key': '',
          'anotherKey': null,
          'yetAnotherKey': 'value',
        };
        expect(map.removeEmpty, {'yetAnotherKey': 'value'});
      });
    });

    group('removeFalsy', () {
      test('removes false values', () {
        final map = {'key': true, 'anotherKey': false};
        expect(map.removeFalsy, {'key': true});
      });
    });

    group('removeEmptyOrFalsy', () {
      test('removes empty, null, and false values', () {
        final map = <String, dynamic>{
          'key': true,
          'anotherKey': false,
          'yetAnotherKey': null,
          'ohMyAnotherKey': '',
        };
        expect(map.removeEmptyOrFalsy, {'key': true});
      });
    });

    group('without', () {
      test('removes specified keys', () {
        final map = <String, dynamic>{
          'key': true,
          'anotherKey': false,
          'yetAnotherKey': null,
        };
        expect(map.without(['anotherKey', 'yetAnotherKey']), {'key': true});
      });
    });
  });
}
