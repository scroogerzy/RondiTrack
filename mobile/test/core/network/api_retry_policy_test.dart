import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/network/api_retry_policy.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';

void main() {
  test('only a no-answer read is eligible for a user retry', () {
    expect(canRetry(const NoAnswerFailure(), isWrite: false), isTrue);
    expect(canRetry(const NoAnswerFailure(), isWrite: true), isFalse);
    expect(canRetry(const UnauthenticatedFailure(), isWrite: false), isFalse);
    expect(canRetry(const ForbiddenFailure(), isWrite: false), isFalse);
    expect(canRetry(const NotFoundFailure(), isWrite: false), isFalse);
    expect(canRetry(const ConflictFailure(), isWrite: false), isFalse);
    expect(canRetry(const RateLimitedFailure(10), isWrite: false), isFalse);
    expect(canRetry(const ServerFailure(), isWrite: false), isFalse);
  });
}
