import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuCastExtension', () {
    test('cast converts to typed value', () {
      final int oneTyped = 1.cast<int>();
      expect(oneTyped, 1);
      expect(oneTyped, isA<int>());
    });

    test('cast converts to String', () {
      final String strTyped = 'hello'.cast<String>();
      expect(strTyped, 'hello');
      expect(strTyped, isA<String>());
    });

    test('cast can upcast to num', () {
      final num numTyped = 42.cast<num>();
      expect(numTyped, 42);
      expect(numTyped, isA<num>());
    });

    test('cast can upcast to Object', () {
      final Object objTyped = 'test'.cast<Object>();
      expect(objTyped, 'test');
      expect(objTyped, isA<Object>());
    });
  });
}
