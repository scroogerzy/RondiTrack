import 'package:dio/dio.dart';

import 'package:ronditrack_mobile/core/config/app_config.dart';
import 'package:ronditrack_mobile/core/network/access_token_store.dart';

/// Adds access tokens, captures configured refresh cookies, and coordinates
/// one refresh across concurrent 401 responses. The refresh client has no
/// session interceptor, so it cannot wait on itself.
class SessionInterceptor extends Interceptor {
  new({
    required this.apiDio,
    required this.refreshDio,
    required this.tokens,
    required this.config,
    DateTime Function()? clock,
    this.refreshMargin = const Duration(seconds: 60),
  }) : _clock = clock ?? DateTime.now;

  final Dio apiDio;
  final Dio refreshDio;
  final AccessTokenStore tokens;
  final AppConfig config;
  final DateTime Function() _clock;
  final Duration refreshMargin;

  Future<String>? _refreshInFlight;
  int? _refreshInFlightGeneration;

  static const _sentTokenKey = 'ronditrack.session.sent-token';
  static const _generationKey = 'ronditrack.session.generation';
  static const _retriedKey = 'ronditrack.session.retried';

  String _path(RequestOptions options) => Uri.parse(options.path).path;

  bool _isAuthRoute(String path) => path.contains('/api/v1/auth/');

  bool _isLoginOrRegister(String path) =>
      path.endsWith('/api/v1/auth/login') ||
      path.endsWith('/api/v1/auth/register');

  bool _isRefreshOrLogout(String path) =>
      path.endsWith('/api/v1/auth/refresh') ||
      path.endsWith('/api/v1/auth/logout');

  bool _isLoginOrRefresh(String path) =>
      path.endsWith('/api/v1/auth/login') ||
      path.endsWith('/api/v1/auth/refresh');

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      await tokens.load();
      final path = _path(options);

      if (_isLoginOrRegister(path)) {
        options.extra[_generationKey] = tokens.sessionGeneration;
        handler.next(options);
        return;
      }

      if (_isRefreshOrLogout(path)) {
        final cookie = tokens.refreshCookie;
        if (cookie != null) options.headers['Cookie'] = cookie;
        options.extra[_generationKey] = tokens.sessionGeneration;
        handler.next(options);
        return;
      }

      final generation = tokens.sessionGeneration;
      if (options.extra[_retriedKey] != true) {
        final expiry = tokens.expiresAtUtc;
        final token = tokens.token;
        if (token != null &&
            expiry != null &&
            !expiry.isAfter(_clock().toUtc().add(refreshMargin))) {
          await refreshAccessToken(expectedGeneration: generation);
        }
      }

      final currentToken = tokens.token;
      if (currentToken != null && currentToken.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $currentToken';
      }
      options.extra[_sentTokenKey] = currentToken;
      options.extra[_generationKey] = tokens.sessionGeneration;
      handler.next(options);
    } on Object catch (error) {
      handler.reject(
        error is DioException
            ? error
            : DioException(requestOptions: options, error: error),
      );
    }
  }

  @override
  Future<void> onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) async {
    try {
      final path = _path(response.requestOptions);
      if (_isLoginOrRefresh(path) || path.endsWith('/api/v1/auth/logout')) {
        final generation =
            response.requestOptions.extra[_generationKey] as int? ??
            tokens.sessionGeneration;
        await _captureConfiguredCookie(
          response,
          expectedGeneration: generation,
          mustFindCookie: _isLoginOrRefresh(path),
        );
      }
      handler.next(response);
    } on Object catch (error) {
      handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          response: response,
          error: error,
        ),
      );
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    final path = _path(request);
    if (err.response?.statusCode != 401 ||
        _isAuthRoute(path) ||
        request.extra[_retriedKey] == true) {
      handler.next(err);
      return;
    }

    final sentToken = request.extra[_sentTokenKey] as String?;
    final requestGeneration = request.extra[_generationKey] as int?;
    if (sentToken == null || requestGeneration == null) {
      handler.next(err);
      return;
    }
    if (requestGeneration != tokens.sessionGeneration) {
      handler.next(err);
      return;
    }

    // A previous request may already have rotated the token before this 401
    // arrived. Replay with that token instead of spending the refresh cookie.
    final currentToken = tokens.token;
    if (currentToken != null && currentToken != sentToken) {
      await _retryWithToken(request, currentToken, handler);
      return;
    }

    try {
      final newToken = await refreshAccessToken(
        expectedGeneration: requestGeneration,
      );
      if (requestGeneration != tokens.sessionGeneration) {
        handler.next(err);
        return;
      }
      await _retryWithToken(request, newToken, handler);
    } on Object catch (refreshError) {
      if (refreshError is DioException) {
        handler.next(refreshError);
      } else {
        handler.next(
          DioException(requestOptions: request, error: refreshError),
        );
      }
    }
  }

  Future<void> _retryWithToken(
    RequestOptions request,
    String token,
    ErrorInterceptorHandler handler,
  ) async {
    request
      ..headers['Authorization'] = 'Bearer $token'
      ..extra[_retriedKey] = true
      ..extra[_sentTokenKey] = token
      ..extra[_generationKey] = tokens.sessionGeneration;
    try {
      handler.resolve(await apiDio.fetch<dynamic>(request));
    } on DioException catch (error) {
      handler.next(error);
    }
  }

  Future<String> refreshAccessToken({int? expectedGeneration}) {
    final generation = expectedGeneration ?? tokens.sessionGeneration;
    final existing = _refreshInFlight;
    if (existing != null && _refreshInFlightGeneration == generation) {
      return existing;
    }

    // A new sign-in may begin while an older refresh is still completing.
    // Do not make the new session wait on or share the old session's future.
    late final Future<String> shared;
    shared = _performRefresh(generation).whenComplete(() {
      if (identical(_refreshInFlight, shared)) {
        _refreshInFlight = null;
        _refreshInFlightGeneration = null;
      }
    });
    _refreshInFlight = shared;
    _refreshInFlightGeneration = generation;
    return shared;
  }

  Future<String> _performRefresh(int generation) async {
    await tokens.load();
    if (generation != tokens.sessionGeneration) {
      throw StateError('The session ended before refresh could start.');
    }
    final cookie = tokens.refreshCookie;
    if (cookie == null || cookie.isEmpty) {
      throw DioException(
        requestOptions: RequestOptions(path: '/api/v1/auth/refresh'),
        error: const FormatException('No refresh credential is stored.'),
      );
    }

    try {
      final response = await refreshDio.post<dynamic>(
        '/api/v1/auth/refresh',
        options: Options(headers: {'Cookie': cookie}),
      );
      if (generation != tokens.sessionGeneration) {
        throw StateError('The session ended while refresh was in progress.');
      }

      await _captureConfiguredCookie(
        response,
        expectedGeneration: generation,
        mustFindCookie: true,
      );
      final body = response.data;
      if (body is! Map) {
        throw const FormatException('Refresh returned an invalid response.');
      }
      final token = body['accessToken']?.toString();
      final expiry = DateTime.tryParse(body['expiresAt']?.toString() ?? '')
          ?.toUtc();
      if (token == null || token.isEmpty || expiry == null) {
        throw const FormatException(
          'Refresh must return accessToken and expiresAt.',
        );
      }
      await tokens.set(
        token,
        expiresAtUtc: expiry,
        expectedGeneration: generation,
      );
      if (generation != tokens.sessionGeneration) {
        throw StateError('The session ended while refresh was in progress.');
      }
      return token;
    } on DioException catch (error) {
      // Only an explicit 401 from the refresh endpoint ends the session.
      // Network failures, 403, 429 and 5xx preserve the stored credentials.
      if (error.response?.statusCode == 401 &&
          generation == tokens.sessionGeneration) {
        await tokens.clear();
      }
      rethrow;
    }
  }

  Future<void> _captureConfiguredCookie(
    Response<dynamic> response, {
    required int expectedGeneration,
    required bool mustFindCookie,
  }) async {
    final values = response.headers.map.entries
        .where((entry) => entry.key.toLowerCase() == 'set-cookie')
        .expand((entry) => entry.value);
    for (final header in values) {
      final pair = header.split(';').first.trim();
      final separator = pair.indexOf('=');
      if (separator < 0) continue;
      final name = pair.substring(0, separator).trim();
      if (name != config.refreshCookieName) continue;
      final value = pair.substring(separator + 1).trim();
      await tokens.saveRefreshCookie(
        value.isEmpty ? null : '$name=$value',
        expectedGeneration: expectedGeneration,
      );
      return;
    }
    if (mustFindCookie) {
      throw FormatException(
        'The auth response did not include the configured '
        '${config.refreshCookieName} cookie.',
      );
    }
  }
}
