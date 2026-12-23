import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuTextStyleExtension', () {
    test('bold sets font weight to w700', () {
      const style = TextStyle();
      expect(style.bold.fontWeight, FontWeight.w700);
    });

    test('semiBold sets font weight to w600', () {
      const style = TextStyle();
      expect(style.semiBold.fontWeight, FontWeight.w600);
    });

    test('medium sets font weight to w500', () {
      const style = TextStyle();
      expect(style.medium.fontWeight, FontWeight.w500);
    });

    test('normal sets font weight to w400', () {
      const style = TextStyle();
      expect(style.normal.fontWeight, FontWeight.w400);
    });

    test('hidden sets color to transparent', () {
      const style = TextStyle();
      expect(style.hidden.color, const Color(0x00000000));
    });

    test('withColor sets specified color', () {
      const style = TextStyle();
      const red = Color(0xFFF44336);
      const blue = Color(0xFF2196F3);
      expect(style.withColor(red).color, red);
      expect(style.withColor(blue).color, blue);
    });
  });
}
