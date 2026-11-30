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
