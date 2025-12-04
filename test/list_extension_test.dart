import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuListExtension', () {
    group('copy', () {
      test('creates new list instance', () {
        final list = [1, 2];
        final copied = list.copy();
        expect(copied, [1, 2]);
        expect(identical(list, copied), false);
      });
    });

    group('nth', () {
      test('returns element at index', () {
        expect([1, 3, 5].nth(0), 1);
        expect([1, 3, 5].nth(1), 3);
        expect([1, 3, 5].nth(2), 5);
      });
    });

    group('uniqBy', () {
      test('removes duplicates by selector', () {
        final cats = [
          {'name': 'Garfield'},
          {'name': 'Garfield'},
          {'name': 'Tom'},
        ];
        final unique = cats.uniqBy<Map<String, String>, String>(
          (cat) => cat['name']!,
        );
        expect(unique.length, 2);
      });
    });

    group('groupBy', () {
      test('groups elements by key', () {
        final items = [
          {'type': 'fruit', 'name': 'apple'},
          {'type': 'fruit', 'name': 'banana'},
          {'type': 'vegetable', 'name': 'carrot'},
        ];
        final grouped = items.groupBy((item) => item['type']!);
        expect(grouped.keys.length, 2);
        expect(grouped['fruit']!.length, 2);
        expect(grouped['vegetable']!.length, 1);
      });
    });

    group('simpleUniq', () {
      test('removes duplicate values', () {
        expect([1, 2, 1, 3, 2].simpleUniq, [1, 2, 3]);
      });
    });

    group('isLast', () {
      test('returns true for last element', () {
        expect([1, 2, 3].isLast(3), true);
      });

      test('returns false for non-last element', () {
        expect([1, 2, 3].isLast(1), false);
      });
    });

    group('isFirst', () {
      test('returns true for first element', () {
        expect([1, 2, 3].isFirst(1), true);
      });

      test('returns false for non-first element', () {
        expect([1, 2, 3].isFirst(3), false);
      });
    });

    group('isNotLast', () {
      test('returns true for non-last element', () {
        expect([1, 2, 3].isNotLast(1), true);
      });

      test('returns false for last element', () {
        expect([1, 2, 3].isNotLast(3), false);
      });
    });

    group('isNotFirst', () {
      test('returns true for non-first element', () {
        expect([1, 2, 3].isNotFirst(3), true);
      });

      test('returns false for first element', () {
        expect([1, 2, 3].isNotFirst(1), false);
      });
    });
  });
}
