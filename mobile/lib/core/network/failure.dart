import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

sealed class Failure implements Exception {
  const new();

  factory from(Object error) => mapFailure(error);
  String get message;
}

final class ValidationFailure extends Failure {
  const new(this.fields);
  final Map<String, List<String>> fields;
  @override
  String get message => fields.values.expand((value) => value).join('\n');
}

final class UnauthenticatedFailure extends Failure {
  const new();
  @override
  String get message => 'Please sign in again.';
}

final class ForbiddenFailure extends Failure {
  const new([this.detail]);
  final String? detail;
  @override
  String get message => detail?.trim().isNotEmpty == true
      ? detail!.trim()
      : 'You do not have permission to do this.';
}

final class NotFoundFailure extends Failure {
  const new([this.detail]);
  final String? detail;
  // A membership-protected 404 must not disclose whether the resource exists.
  @override
  String get message => 'Not found';
}

final class ConflictFailure extends Failure {
  const new([this.detail]);
  final String? detail;
  @override
  String get message => detail?.trim().isNotEmpty == true
      ? detail!.trim()
      : 'This information has changed. Refresh and try again.';
}

final class RuleFailure extends Failure {
  const new(this.detail);
  final String detail;
  @override
  String get message => detail;
}

final class RateLimitedFailure extends Failure {
  const new(this.waitSeconds);
  final int? waitSeconds;
  @override
  String get message => waitSeconds == null
      ? 'Please wait before trying again.'
      : 'Please wait $waitSeconds seconds before trying again.';
}

final class ServerFailure extends Failure {
  const new({this.correlationId});
  final String? correlationId;
  @override
  String get message => correlationId == null || correlationId!.isEmpty
      ? 'Sorry, something went wrong. Please try again later.'
      : 'Sorry, something went wrong. Reference: $correlationId';
}

final class NoAnswerFailure extends Failure {
  const new();
  @override
  String get message => "You're offline, or we couldn't reach the server.";
}

Failure mapFailure(Object error) {
  if (error is Failure) return error;

  // Future.wait(..., eagerError: false) can wrap individual failures in a
  // ParallelWaitError. Prefer a nested 404 so membership-hidden resources
  // remain indistinguishable from resources that do not exist.
  if (error is ParallelWaitError) {
    final mapped = <Failure>[];
    for (final nested in _parallelErrorValues(error.errors)) {
      if (nested is AsyncError) mapped.add(mapFailure(nested.error));
    }
    for (final failure in mapped) {
      if (failure is NotFoundFailure) return failure;
    }
    return mapped.isNotEmpty ? mapped.first : const ServerFailure();
  }

  if (error is DioException) {
    final response = error.response;
    if (response == null) return const NoAnswerFailure();

    final status = response.statusCode ?? 0;
    final problem = _problemMap(response.data);
    final detail = problem['detail']?.toString();
    final correlationId =
        problem['correlationId']?.toString() ??
        response.headers.value('X-Correlation-ID');

    if (status == 400 || status == 422) {
      final errors = problem['errors'];
      if (errors is Map) {
        return ValidationFailure({
          for (final entry in errors.entries)
            entry.key.toString(): entry.value is List
                ? (entry.value as List).map((item) => item.toString()).toList()
                : [entry.value.toString()],
        });
      }
      return RuleFailure(
        detail?.trim().isNotEmpty == true
            ? detail!.trim()
            : 'Please check the information and try again.',
      );
    }
    if (status == 401) return const UnauthenticatedFailure();
    if (status == 403) return ForbiddenFailure(detail);
    if (status == 404) return NotFoundFailure(detail);
    // This API uses Version and HTTP 409 for stale writes. 412 is not part
    // of this contract and therefore remains an ordinary rule failure.
    if (status == 409) return ConflictFailure(detail);
    if (status == 429) {
      final seconds = int.tryParse(
        response.headers.value('Retry-After')?.trim() ?? '',
      );
      return RateLimitedFailure(
        seconds != null && seconds > 0 ? seconds : null,
      );
    }
    if (status >= 500) return ServerFailure(correlationId: correlationId);

    return RuleFailure(
      detail?.trim().isNotEmpty == true
          ? detail!.trim()
          : 'The request could not be completed.',
    );
  }

  if (error is FormatException) return const ServerFailure();
  return const ServerFailure();
}

Map<String, dynamic> _problemMap(Object? data) {
  if (data is Map) return Map<String, dynamic>.from(data);
  if (data is String) {
    try {
      final decoded = jsonDecode(data);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } on FormatException {
      // HTML proxy pages and malformed JSON are not user-facing details.
    }
  }
  return const <String, dynamic>{};
}

Iterable<Object?> _parallelErrorValues(Object? errors) {
  if (errors is Iterable) return errors.cast<Object?>();
  return switch (errors) {
    (final first,) => [first],
    (final first, final second) => [first, second],
    (final first, final second, final third) => [first, second, third],
    (final first, final second, final third, final fourth) => [
      first,
      second,
      third,
      fourth,
    ],
    (final first, final second, final third, final fourth, final fifth) => [
      first,
      second,
      third,
      fourth,
      fifth,
    ],
    _ => const <Object?>[],
  };
}
