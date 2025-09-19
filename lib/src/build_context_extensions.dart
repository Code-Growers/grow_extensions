import 'package:flutter/widgets.dart';

extension FebuBuildContextExtension on BuildContext {
  /// Shorthand access to MediaQuery instance on current BuildContext
  /// ```dart
  ///  context.mq // MediaQuery
  /// ```
  MediaQueryData get mq => MediaQuery.of(this);

  /// Gets the top view inset from MediaQuery
  /// ```dart
  ///  context.viewInsetsTop // double
  /// ```
  double get viewInsetsTop => mq.viewInsets.top;

  /// Gets the top view insets from MediaQuery with extra value added
  /// ```dart
  ///  context.viewInsetsTopWith(16) // double
  /// ```
  double viewInsetsTopWith(double extra) => viewInsetsTop + extra;

  /// Gets the left view inset from MediaQuery
  /// ```dart
  ///  context.viewInsetsLeft // double
  /// ```
  double get viewInsetsLeft => mq.viewInsets.left;

  /// Gets the left view insets from MediaQuery with extra value added
  /// ```dart
  ///  context.viewInsetsLeftWith(16) // double
  /// ```
  double viewInsetsLeftWith(double extra) => viewInsetsLeft + extra;

  /// Gets the right view inset from MediaQuery
  /// ```dart
  ///  context.viewInsetsRight // double
  /// ```
  double get viewInsetsRight => mq.viewInsets.right;

  /// Gets the right view insets from MediaQuery with extra value added
  /// ```dart
  ///  context.viewInsetsRightWith(16) // double
  /// ```
  double viewInsetsRightWith(double extra) => viewInsetsRight + extra;

  /// Gets the bottom view inset from MediaQuery
  /// ```dart
  ///  context.viewInsetsBottom // double
  /// ```
  double get viewInsetsBottom => mq.viewInsets.bottom;

  /// Gets the bottom view insets from MediaQuery with extra value added
  /// ```dart
  ///  context.viewInsetsBottomWith(16) // double
  /// ```
  double viewInsetsBottomWith(double extra) => viewInsetsBottom + extra;

  /// Gets the top padding from MediaQuery
  /// ```dart
  ///  context.paddingTop // double
  /// ```
  double get paddingTop => mq.padding.top;

  /// Gets the top padding from MediaQuery with extra value added
  /// ```dart
  ///  context.paddingTopWith(16) // double
  /// ```
  double paddingTopWith(double extra) => paddingTop + extra;

  /// Gets the left padding from MediaQuery
  /// ```dart
  ///  context.paddingLeft // double
  /// ```
  double get paddingLeft => mq.padding.left;

  /// Gets the left padding from MediaQuery with extra value added
  /// ```dart
  ///  context.paddingLeftWith(16) // double
  /// ```
  double paddingLeftWith(double extra) => paddingLeft + extra;

  /// Gets the right padding from MediaQuery
  /// ```dart
  ///  context.paddingRight // double
  /// ```
  double get paddingRight => mq.padding.right;

  /// Gets the right padding from MediaQuery with extra value added
  /// ```dart
  ///  context.paddingRightWith(16) // double
  /// ```
  double paddingRightWith(double extra) => paddingRight + extra;

  /// Gets the bottom padding from MediaQuery
  /// ```dart
  ///  context.paddingBottom // double
  /// ```
  double get paddingBottom => mq.padding.bottom;

  /// Gets the bottom padding from MediaQuery with extra value added
  /// ```dart
  ///  context.paddingBottomWith(16) // double
  /// ```
  double paddingBottomWith(double extra) => paddingBottom + extra;

  /// Gets the width from MediaQuery size
  /// ```dart
  ///  context.width // double
  /// ```
  double get width => mq.size.width;

  /// Gets the height from MediaQuery size
  /// ```dart
  ///  context.height // double
  /// ```
  double get height => mq.size.height;

  /// Shorthand access to TextScaler instance on current MediaQuery
  /// ```dart
  ///  context.textScaler // TextScaler
  /// ```
  TextScaler get textScaler => mq.textScaler;

  /// Scales values based on current MediaQuery text scaler value
  /// ```dart
  ///  context.scale(1.0) // 2.0
  /// ```
  double textScalerScale(double value) => textScaler.scale(value);

  /// Check whether text is scaled based on current MediaQuery text scaler value
  /// ```dart
  ///  context.textScaled // false
  /// ```
  bool get textScaled => textScaler.scale(1) > 1;
}
