extension FebuKotlinStyleExtension<T> on T? {
  /// Kotlin-like `let` operator. If called on a non-null value, the function is invoked with the current value.
  /// Be sure to use optional chaining when expecting possible null values.
  /// ```dart
  /// 1.let((value) => value + 1) // 2
  /// null.let((value) => value + 1) // null
  /// ```
  R? let<R>(R Function(T) func) {
    if (this != null) {
      return func(this as T);
    }
    return null;
  }

  /// Kotlin-like `apply` operator. If called on a non-null value, the function is invoked with the current value.
  /// Returns the original object.
  /// ```dart
  /// myObject.apply((it) => it.name = 'test') // returns myObject
  /// null.apply((it) => it.name = 'test') // returns null
  /// ```
  T? apply(void Function(T) func) {
    if (this != null) {
      func(this as T);
    }
    return this;
  }

  /// Kotlin-like `also` operator. Calls the function with the current value and returns the original object.
  /// Be sure to use optional chaining when expecting possible null values.
  /// ```dart
  /// 1.also((value) => print(value)) // prints 1, returns 1
  /// null.also((value) => print(value)) // prints null, returns null
  /// ```
  T? also(void Function(T?) func) {
    func(this);
    return this;
  }

  /// Kotlin-like `run` operator. If called on a non-null value, the function is invoked and its result is returned.
  /// Be sure to use optional chaining when expecting possible null values.
  /// ```dart
  /// 1.run(() => 'Meeeoow') // 'Meeeoow'
  /// null.run(() => 'Puuurr') // null
  /// ```
  R? run<R>(R Function() func) {
    if (this != null) {
      return func();
    }
    return null;
  }
}
