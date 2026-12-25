import 'package:flutter/foundation.dart';

/// Utility class that simplifies handling errors without throwing exceptions
/// across architectural boundaries.
///
/// Return a [Result] from repositories and services to make success and
/// failure outcomes explicit and exhaustively switchable.
@immutable
sealed class Result<T> {
  const Result();

  /// Creates a successful [Result] containing [value].
  const factory Result.ok(T value) = Ok<T>._;

  /// Creates an error [Result] containing [error].
  const factory Result.error(Exception error) = Error<T>._;

  /// Whether this result represents a successful value.
  bool get isOk => this is Ok<T>;

  /// Whether this result represents a failure.
  bool get isError => this is Error<T>;

  /// Transforms this result into [R] by handling both [ok] and [error] cases.
  R fold<R>({
    required R Function(T value) ok,
    required R Function(Exception error) error,
  }) {
    return switch (this) {
      Ok<T>(:final value) => ok(value),
      Error<T>(error: final exception) => error(exception),
    };
  }
}

/// A successful [Result] with a [value].
final class Ok<T> extends Result<T> {
  const Ok._(this.value);

  /// The returned value of this result.
  final T value;

  @override
  String toString() => 'Result<$T>.ok($value)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Ok<T> &&
          runtimeType == other.runtimeType &&
          value == other.value;

  @override
  int get hashCode => value.hashCode;
}

/// A failed [Result] with an [error].
final class Error<T> extends Result<T> {
  const Error._(this.error);

  /// The error returned by this result.
  final Exception error;

  @override
  String toString() => 'Result<$T>.error($error)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Error<T> &&
          runtimeType == other.runtimeType &&
          error == other.error;

  @override
  int get hashCode => error.hashCode;
}
