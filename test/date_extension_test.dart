import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuDateExtension', () {
    test('isToday returns true for today', () {
      expect(DateTime.now().isToday, true);
    });

    test('isToday returns false for yesterday', () {
      final yesterday = DateTime.now().subtract(const Duration(days: 1));
      expect(yesterday.isToday, false);
    });

    test('isToday returns false for tomorrow', () {
      final tomorrow = DateTime.now().add(const Duration(days: 1));
      expect(tomorrow.isToday, false);
    });

    test('isNotToday returns false for today', () {
      expect(DateTime.now().isNotToday, false);
    });

    test('isNotToday returns true for yesterday', () {
      final yesterday = DateTime.now().subtract(const Duration(days: 1));
      expect(yesterday.isNotToday, true);
    });

    test('isSameMonth returns true for same month', () {
      expect(DateTime.now().isSameMonth, true);
    });

    test('isSameMonth returns false for different month', () {
      final now = DateTime.now();
      final differentMonth = DateTime(now.year, now.month + 2, now.day);
      expect(differentMonth.isSameMonth, false);
    });

    test('isSameDate returns true for same date', () {
      final date1 = DateTime(2024, 1, 15, 10, 30);
      final date2 = DateTime(2024, 1, 15, 20, 45);
      expect(date1.isSameDate(date2), true);
    });

    test('isSameDate returns false for different date', () {
      final date1 = DateTime(2024, 1, 15);
      final date2 = DateTime(2024, 1, 16);
      expect(date1.isSameDate(date2), false);
    });

    test('secondsSinceEpoch returns correct value', () {
      final date = DateTime.fromMillisecondsSinceEpoch(1681234567000);
      expect(date.secondsSinceEpoch, 1681234567);
    });
  });
}
