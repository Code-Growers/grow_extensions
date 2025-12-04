import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grow_extensions/grow_extensions.dart';

void main() {
  group('FebuBuildContextExtension', () {
    testWidgets('mq returns MediaQueryData', (tester) async {
      late MediaQueryData mediaQuery;

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              mediaQuery = context.mq;
              return const SizedBox();
            },
          ),
        ),
      );

      expect(mediaQuery, isA<MediaQueryData>());
    });

    testWidgets('viewInsetsBottom returns correct value', (tester) async {
      late double bottomInset;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(viewInsets: EdgeInsets.only(bottom: 100)),
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                bottomInset = context.viewInsetsBottom;
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(bottomInset, 100.0);
    });

    testWidgets('viewInsetsBottomWith adds extra value', (tester) async {
      late double bottomInset;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(viewInsets: EdgeInsets.only(bottom: 100)),
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                bottomInset = context.viewInsetsBottomWith(16);
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(bottomInset, 116.0);
    });

    testWidgets('paddingTop returns correct value', (tester) async {
      late double topPadding;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(padding: EdgeInsets.only(top: 44)),
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                topPadding = context.paddingTop;
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(topPadding, 44.0);
    });

    testWidgets('paddingTopWith adds extra value', (tester) async {
      late double topPadding;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(padding: EdgeInsets.only(top: 44)),
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                topPadding = context.paddingTopWith(10);
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(topPadding, 54.0);
    });

    testWidgets('width returns correct value', (tester) async {
      late double width;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(400, 800)),
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                width = context.width;
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(width, 400.0);
    });

    testWidgets('height returns correct value', (tester) async {
      late double height;

      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(400, 800)),
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                height = context.height;
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      expect(height, 800.0);
    });
  });
}
