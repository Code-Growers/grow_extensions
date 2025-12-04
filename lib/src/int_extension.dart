extension FebuIntExtension on int {
  /// Integer is increased by value passed as param.
  /// ```dart
  /// 1.add(2) == 3
  /// ```
  int add(int numberToAdd) => this + numberToAdd;

  /// Integer is subtracted by value passed as param.
  /// ```dart
  /// 3.sub(1) == 2
  /// ```
  int sub(int numberToSubtract) => this - numberToSubtract;

  /// Integer is multiplied by value passed as param.
  /// ```dart
  /// 2.mul(3) == 6
  /// ```
  int mul(int numberToMultiply) => this * numberToMultiply;

  /// Integer is divided by value passed as param.
  /// ```dart
  /// 6.div(3) == 2.0
  /// ```
  double div(num numberToDivide) => this / numberToDivide;

  /// Integer division by value passed as param.
  /// ```dart
  /// 7.intDiv(3) == 2
  /// ```
  int intDiv(int numberToDivide) => this ~/ numberToDivide;
}
