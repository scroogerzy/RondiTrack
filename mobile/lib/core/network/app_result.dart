import 'package:ronditrack_mobile/core/network/failure.dart';

sealed class AppResult<T> {
  const new();

  factory success(T value) = Success<T>;
  factory failure(Failure failure) = Failed<T>;
}

final class Success<T> extends AppResult<T> {
  const new(this.value);
  final T value;
}

final class Failed<T> extends AppResult<T> {
  const new(this.failure);
  final Failure failure;
}

extension AppResultUnwrap<T> on AppResult<T> {
  /// Throw the domain Failure so Riverpod stores it in AsyncError.
  T unwrap() => switch (this) {
    Success<T>(:final value) => value,
    Failed<T>(:final failure) => throw failure,
  };
}
