import 'package:ronditrack_mobile/core/network/failure.dart';

/// The client does not replay a write or any HTTP 4xx/5xx response. A
/// no-answer failure is exposed with a manual
/// Try again action, which creates a new request only after the user asks.
bool canRetry(Failure failure, {required bool isWrite}) =>
    !isWrite && failure is NoAnswerFailure;
