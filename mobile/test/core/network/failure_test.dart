import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';

DioException responseError(
  int status, {
  Object? data,
  Map<String, List<String>> headers = const {},
}) {
  final request = RequestOptions(path: '/api/v1/test');
  return DioException(
    requestOptions: request,
    response: Response<dynamic>(
      requestOptions: request,
      statusCode: status,
      data: data,
      headers: Headers.fromMap(headers),
    ),
    type: DioExceptionType.badResponse,
  );
}

void main() {
  test('400 field errors retain their field names and messages', () {
    final failure = mapFailure(
      responseError(
        400,
        data: {
          'detail': 'Check the fields.',
          'errors': {
            'monthlyContribution': ['Must be greater than zero.'],
          },
        },
      ),
    );
    expect(failure, isA<ValidationFailure>());
    expect((failure as ValidationFailure).fields['monthlyContribution'], [
      'Must be greater than zero.',
    ]);
  });

  test('401, 403, 404 and 409 map to their own failure cases', () {
    expect(mapFailure(responseError(401)), isA<UnauthenticatedFailure>());
    final forbidden = mapFailure(
      responseError(403, data: {'detail': 'Treasurer only.'}),
    );
    expect(forbidden, isA<ForbiddenFailure>());
    expect(forbidden.message, 'Treasurer only.');
    final notFound = mapFailure(
      responseError(404, data: {'detail': 'Private detail.'}),
    );
    expect(notFound, isA<NotFoundFailure>());
    expect(notFound.message, 'Not found');
    expect(mapFailure(responseError(409)), isA<ConflictFailure>());
    expect(mapFailure(responseError(412)), isA<RuleFailure>());
  });

  test('429 wait comes from Retry-After and is never invented', () {
    final limited = mapFailure(
      responseError(
        429,
        headers: {
          'retry-after': ['27'],
        },
      ),
    ) as RateLimitedFailure;
    expect(limited.waitSeconds, 27);
    final missingHeader = mapFailure(responseError(429)) as RateLimitedFailure;
    expect(missingHeader.waitSeconds, isNull);
    expect(missingHeader.message, 'Please wait before trying again.');
  });

  test('HTML 502 is a safe server failure with a copyable reference', () {
    final failure = mapFailure(
      responseError(
        502,
        data: '<html>Upstream proxy error with private server detail</html>',
        headers: {
          'x-correlation-id': ['trace-abc-123'],
        },
      ),
    ) as ServerFailure;
    expect(failure.correlationId, 'trace-abc-123');
    expect(failure.message, contains('trace-abc-123'));
    expect(failure.message, isNot(contains('private server detail')));
  });

  test('no response maps to the offline failure', () {
    final error = DioException(
      requestOptions: RequestOptions(path: '/api/v1/test'),
      type: DioExceptionType.connectionError,
    );
    expect(mapFailure(error), isA<NoAnswerFailure>());
    expect(
      mapFailure(error).message,
      "You're offline, or we couldn't reach the server.",
    );
  });

  test('404 nested in list-shaped ParallelWaitError remains not found', () {
    final notFound = responseError(404);
    final serverError = responseError(502);
    final parallel = ParallelWaitError<List<Object?>, List<AsyncError?>>(
      [null, null],
      [
        AsyncError(serverError, StackTrace.current),
        AsyncError(notFound, StackTrace.current),
      ],
      errorCount: 2,
      defaultError: AsyncError(serverError, StackTrace.current),
    );
    expect(mapFailure(parallel), isA<NotFoundFailure>());
  });

  test('404 in a record-shaped ParallelWaitError beats its first 500', () {
    final parallel = ParallelWaitError(
      (null, null),
      (
        AsyncError(responseError(502), StackTrace.current),
        AsyncError(responseError(404), StackTrace.current),
      ),
      errorCount: 2,
      defaultError: AsyncError(responseError(502), StackTrace.current),
    );
    expect(mapFailure(parallel), isA<NotFoundFailure>());
  });
}
