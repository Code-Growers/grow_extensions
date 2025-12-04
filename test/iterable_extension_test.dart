import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuIterableExtension', () {
    group('whereToList', () {
      test('filters and converts to list', () {
        final result = [1, 2, 3, 4, 5].whereToList((x) => x > 2);
        expect(result, [3, 4, 5]);
        expect(result, isA<List<int>>());
      });
    });

    group('mapToList', () {
      test('maps and converts to list', () {
        final result = [1, 2, 3].mapToList((x) => x * 2);
        expect(result, [2, 4, 6]);
        expect(result, isA<List<int>>());
      });
    });

    group('firstWhereOrNull', () {
      test('returns first matching element', () {
        expect([1, 2, 3].firstWhereOrNull((x) => x > 1), 2);
      });

      test('returns null when no match', () {
        expect([1, 2, 3].firstWhereOrNull((x) => x > 5), null);
      });

      test('returns null for empty list', () {
        expect(<int>[].firstWhereOrNull((x) => x > 1), null);
      });
    });

    group('lastWhereOrNull', () {
      test('returns last matching element', () {
        expect([1, 2, 3, 4].lastWhereOrNull((x) => x > 1), 4);
      });

      test('returns null when no match', () {
        expect([1, 2, 3].lastWhereOrNull((x) => x > 5), null);
      });
    });

    group('firstWhereOrFallback', () {
      test('returns first matching element', () {
        expect([1, 2, 3].firstWhereOrFallback((x) => x > 1, fallback: 0), 2);
      });

      test('returns fallback when no match', () {
        expect([1, 2, 3].firstWhereOrFallback((x) => x > 5, fallback: 0), 0);
      });
    });

    group('lastWhereOrFallback', () {
      test('returns last matching element', () {
        expect([1, 2, 3, 4].lastWhereOrFallback((x) => x > 1, fallback: 0), 4);
      });

      test('returns fallback when no match', () {
        expect([1, 2, 3].lastWhereOrFallback((x) => x > 5, fallback: 0), 0);
      });
    });

    group('atOrNull', () {
      test('returns element at index', () {
        expect([1, 2, 3].atOrNull(0), 1);
        expect([1, 2, 3].atOrNull(2), 3);
      });

      test('returns null for out of bounds index', () {
        expect([1].atOrNull(2), null);
      });

      test('returns null for negative index', () {
        expect([1].atOrNull(-1), null);
      });
    });
  });
}
