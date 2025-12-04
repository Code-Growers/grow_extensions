extension FebuDoubleExtension on double {
  /// Double is increased by value passed as param.
  /// ```dart
  /// 1.5.add(2.5) == 4.0
  /// ```
  double add(num numberToAdd) => this + numberToAdd;

  /// Double is subtracted by value passed as param.
  /// ```dart
  /// 3.5.sub(1.5) == 2.0
  /// ```
  double sub(num numberToSubtract) => this - numberToSubtract;

  /// Double is multiplied by value passed as param.
  /// ```dart
  /// 2.5.mul(2) == 5.0
  /// ```
  double mul(num numberToMultiply) => this * numberToMultiply;

  /// Double is divided by value passed as param.
  /// ```dart
  /// 6.0.div(3) == 2.0
  /// ```
  double div(num numberToDivide) => this / numberToDivide;
}
