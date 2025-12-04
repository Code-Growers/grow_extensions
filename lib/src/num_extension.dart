extension FebuNumExtension on num {
  /// Number is increased by value passed as param.
  /// ```dart
  /// 1.add(1) == 2
  /// ```
  num add(num numberToAdd) => this + numberToAdd;

  /// Number is subtracted by value passed as param.
  /// ```dart
  /// 2.sub(1) == 1
  /// ```
  num sub(num numberToSubtract) => this - numberToSubtract;

  /// Number is multiplied by value passed as param.
  /// ```dart
  /// 2.mul(3) == 6
  /// ```
  num mul(num numberToMultiply) => this * numberToMultiply;

  /// Number is divided by value passed as param.
  /// ```dart
  /// 6.div(3) == 2
  /// ```
  double div(num numberToDivide) => this / numberToDivide;

  /// Number is greater than one passed in param.
  /// ```dart
  /// 2.gt(1) == true
  /// 1.gt(1) == false
  /// 3.gt(1) == false
  /// ```
  bool gt(num numberToBeLower) => this > numberToBeLower;

  /// Number is less or equal than one passed in param
  /// ```dart
  /// 2.lt(3) == true
  /// 3.lt(3) == true
  /// 4.lt(3) == false
  /// ```
  bool lt(num numberToBeLower) => this < numberToBeLower;

  /// Whether number is greater or equal than one passed in param
  /// ```dart
  /// 2.gte(1) == true
  /// 1.gte(1) == true
  /// 1.gte(3) == false
  /// ```
  bool gte(num numberToBeLower) => this >= numberToBeLower;

  /// Number is less or equal than one passed in param
  /// ```dart
  /// 2.lte(4) == true
  /// 1.lte(1) == true
  /// 5.lte(3) == false
  /// ```
  bool lte(num numberToBeLower) => this <= numberToBeLower;

  /// Number equal to one passed in param
  /// ```dart
  /// 2.eq(4) == false
  /// 2.eq(2) == true
  /// 2.0.eq(2.0) == true
  /// ```
  bool eq(num numberToEqual) => this == numberToEqual;

  /// Number not equal to one passed in param
  /// ```dart
  /// 2.notEq(4) == true
  /// 2.notEq(2) == false
  /// 2.0.notEq(2.0) == false
  /// ```
  bool notEq(num numberNotToEqual) => this != numberNotToEqual;

  /// Returns `true` if this number is even.
  /// ```dart
  /// 2.isEven == true
  /// 3.isEven == false
  /// ```
  bool get isEven {
    if (this is int) {
      return this % 2 == 0;
    } else if (this is double) {
      return (this % 2).toInt() == 0;
    }
    return false;
  }

  /// Returns `true` if this number is odd.
  /// ```dart
  /// 3.isOdd == true
  /// 2.isOdd == false
  /// ```
  bool get isOdd {
    if (this is int) {
      return this % 2 != 0;
    } else if (this is double) {
      return (this % 2).toInt() != 0;
    }
    return false;
  }

  /// Returns this number squared.
  /// ```dart
  /// 3.squared == 9
  /// 4.squared == 16
  /// ```
  num get squared => this * this;

  /// Returns this number cubed.
  /// ```dart
  /// 2.cubed == 8
  /// 3.cubed == 27
  /// ```
  num get cubed => this * this * this;

  /// Returns `true` if this number is zero.
  /// ```dart
  /// 0.isZero == true
  /// 1.isZero == false
  /// ```
  bool get isZero => this == 0;

  /// Returns `true` if this number is negative.
  /// ```dart
  /// (-1).isNegative == true
  /// 1.isNegative == false
  /// ```
  bool get isNegative => this < 0;

  /// Returns `true` if this number is positive.
  /// ```dart
  /// 1.isPositive == true
  /// (-1).isPositive == false
  /// ```
  bool get isPositive => this > 0;
}
