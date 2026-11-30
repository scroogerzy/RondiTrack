import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/config/app_config.dart';
import 'package:ronditrack_mobile/core/network/access_token_store.dart';
import 'package:ronditrack_mobile/core/network/session_interceptor.dart';

class _MemoryRefreshCredentialStore implements RefreshCredentialStore {
  String? value;

  @override
  Future<void> deleteRefreshCookie() async {
    value = null;
  }

  @override
  Future<String?> readRefreshCookie() async => value;

  @override
  Future<void> writeRefreshCookie(String value) async {
    this.value = value;
  }
}

class _Adapter implements HttpClientAdapter {
  _Adapter(this.handle);

  final Future<ResponseBody> Function(RequestOptions options) handle;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => handle(options);

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(
  int status,
  Map<String, Object?> body, {
  Map<String, List<String>> headers = const {},
}) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
    ...headers,
  },
);

final _config = AppConfig(
  'dev',
  Uri.parse('https://mobile-api.example.test'),
  refreshCookieName: 'refresh_token',
);

Future<AccessTokenStore> _tokens({DateTime? expiry}) async {
  final store = _MemoryRefreshCredentialStore()
    ..value = 'refresh_token=old-refresh';
  final tokens = AccessTokenStore(secureStore: store);
  await tokens.load();
  await tokens.set(
    'old-access',
    expiresAtUtc:
        expiry ?? DateTime.now().toUtc().add(const Duration(minutes: 8)),
  );
  return tokens;
}

void main() {
  group('SessionInterceptor', () {
    test(
      'three simultaneous 401 responses share exactly one refresh',
      () async {
        final tokens = await _tokens();
        var refreshCalls = 0;
        final api = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
        final refresh = Dio(
          BaseOptions(baseUrl: _config.apiBaseUrl.toString()),
        );
        api.httpClientAdapter = _Adapter((request) async {
          if (request.headers['Authorization'] == 'Bearer fresh-access') {
            return _json(200, {'path': request.path});
          }
          return _json(401, {'detail': 'expired'});
        });
        refresh.httpClientAdapter = _Adapter((request) async {
          refreshCalls++;
          expect(request.path, '/api/v1/auth/refresh');
          expect(request.headers['Cookie'], 'refresh_token=old-refresh');
          await Future<void>.delayed(const Duration(milliseconds: 30));
          return _json(
            200,
            {
              'accessToken': 'fresh-access',
              'expiresAt': DateTime.now()
                  .toUtc()
                  .add(const Duration(minutes: 15))
                  .toIso8601String(),
            },
            headers: {
              'set-cookie': [
                'refresh_token=new-refresh; Path=/api/v1/auth; HttpOnly',
              ],
            },
          );
        });
        api.interceptors.add(
          SessionInterceptor(
            apiDio: api,
            refreshDio: refresh,
            tokens: tokens,
            config: _config,
          ),
        );
        addTearDown(api.close);
        addTearDown(refresh.close);

        final responses = await Future.wait([
          api.get<dynamic>('/api/v1/private/one'),
          api.get<dynamic>('/api/v1/private/two'),
          api.get<dynamic>('/api/v1/private/three'),
        ]);

        expect(responses, hasLength(3));
        expect(
          responses.every((response) => response.statusCode == 200),
          isTrue,
        );
        expect(refreshCalls, 1);
        expect(tokens.token, 'fresh-access');
        expect(tokens.refreshCookie, 'refresh_token=new-refresh');
      },
    );

    test(
      'a late 401 for an old token replays without a second refresh',
      () async {
        final tokens = await _tokens();
        var refreshCalls = 0;
        final api = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
        final refresh = Dio(
          BaseOptions(baseUrl: _config.apiBaseUrl.toString()),
        );
        api.httpClientAdapter = _Adapter((request) async {
          final isSlow = request.path.endsWith('/slow');
          final isRetry = request.extra['ronditrack.session.retried'] == true;
          if (isSlow && !isRetry) {
            await Future<void>.delayed(const Duration(milliseconds: 100));
            return _json(401, {'detail': 'late old-token response'});
          }
          if (request.headers['Authorization'] == 'Bearer fresh-access') {
            return _json(200, {'ok': true});
          }
          return _json(401, {'detail': 'expired'});
        });
        refresh.httpClientAdapter = _Adapter((request) async {
          refreshCalls++;
          await Future<void>.delayed(const Duration(milliseconds: 10));
          return _json(
            200,
            {
              'accessToken': 'fresh-access',
              'expiresAt': DateTime.now()
                  .toUtc()
                  .add(const Duration(minutes: 15))
                  .toIso8601String(),
            },
            headers: {
              'set-cookie': [
                'refresh_token=rotated-refresh; Path=/api/v1/auth',
              ],
            },
          );
        });
        api.interceptors.add(
          SessionInterceptor(
            apiDio: api,
            refreshDio: refresh,
            tokens: tokens,
            config: _config,
          ),
        );
        addTearDown(api.close);
        addTearDown(refresh.close);

        final slow = api.get<dynamic>('/api/v1/private/slow');
        await Future<void>.delayed(const Duration(milliseconds: 5));
        final fast = await api.get<dynamic>('/api/v1/private/fast');
        final delayed = await slow;

        expect(fast.statusCode, 200);
        expect(delayed.statusCode, 200);
        expect(refreshCalls, 1);
      },
    );

    test('refresh before expiry without waiting for a 401', () async {
      final tokens = await _tokens(
        expiry: DateTime.now().toUtc().add(const Duration(seconds: 10)),
      );
      var refreshCalls = 0;
      final api = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
      final refresh = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
      api.httpClientAdapter = _Adapter((request) async {
        expect(request.headers['Authorization'], 'Bearer fresh-access');
        return _json(200, {'ok': true});
      });
      refresh.httpClientAdapter = _Adapter((request) async {
        refreshCalls++;
        return _json(
          200,
          {
            'accessToken': 'fresh-access',
            'expiresAt': DateTime.now()
                .toUtc()
                .add(const Duration(minutes: 15))
                .toIso8601String(),
          },
          headers: {
            'set-cookie': ['refresh_token=rotated-refresh; Path=/api/v1/auth'],
          },
        );
      });
      api.interceptors.add(
        SessionInterceptor(
          apiDio: api,
          refreshDio: refresh,
          tokens: tokens,
          config: _config,
        ),
      );
      addTearDown(api.close);
      addTearDown(refresh.close);

      final response = await api.get<dynamic>('/api/v1/private/data');

      expect(response.statusCode, 200);
      expect(refreshCalls, 1);
    });

    test('a 429 from refresh preserves both credentials', () async {
      final tokens = await _tokens();
      final api = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
      final refresh = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
      api.httpClientAdapter = _Adapter((request) async => _json(401, {}));
      refresh.httpClientAdapter = _Adapter(
        (request) async => ResponseBody.fromString(
          jsonEncode({'detail': 'slow down'}),
          429,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
            'retry-after': ['17'],
          },
        ),
      );
      api.interceptors.add(
        SessionInterceptor(
          apiDio: api,
          refreshDio: refresh,
          tokens: tokens,
          config: _config,
        ),
      );
      addTearDown(api.close);
      addTearDown(refresh.close);

      await expectLater(
        api.get<dynamic>('/api/v1/private/data'),
        throwsA(isA<DioException>()),
      );

      expect(tokens.token, 'old-access');
      expect(tokens.refreshCookie, 'refresh_token=old-refresh');
    });

    test('only a refresh 401 clears the session credentials', () async {
      final tokens = await _tokens();
      final api = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
      final refresh = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
      api.httpClientAdapter = _Adapter((request) async => _json(401, {}));
      refresh.httpClientAdapter = _Adapter((request) async => _json(401, {}));
      api.interceptors.add(
        SessionInterceptor(
          apiDio: api,
          refreshDio: refresh,
          tokens: tokens,
          config: _config,
        ),
      );
      addTearDown(api.close);
      addTearDown(refresh.close);

      await expectLater(
        api.get<dynamic>('/api/v1/private/data'),
        throwsA(isA<DioException>()),
      );

      expect(tokens.token, isNull);
      expect(tokens.refreshCookie, isNull);
    });

    test(
      'a refresh that completes after sign-out cannot restore credentials',
      () async {
        final tokens = await _tokens();
        final refreshResponse = Completer<ResponseBody>();
        final refreshStarted = Completer<void>();
        final api = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
        final refresh = Dio(
          BaseOptions(baseUrl: _config.apiBaseUrl.toString()),
        );
        api.httpClientAdapter = _Adapter((request) async => _json(401, {}));
        refresh.httpClientAdapter = _Adapter((request) {
          if (!refreshStarted.isCompleted) refreshStarted.complete();
          return refreshResponse.future;
        });
        api.interceptors.add(
          SessionInterceptor(
            apiDio: api,
            refreshDio: refresh,
            tokens: tokens,
            config: _config,
          ),
        );
        addTearDown(api.close);
        addTearDown(refresh.close);

        final pendingRequest = api.get<dynamic>('/api/v1/private/data');
        await refreshStarted.future;
        await tokens.clear();
        refreshResponse.complete(
          _json(
            200,
            {
              'accessToken': 'late-access',
              'expiresAt': DateTime.now()
                  .toUtc()
                  .add(const Duration(minutes: 15))
                  .toIso8601String(),
            },
            headers: {
              'set-cookie': ['refresh_token=late-refresh; Path=/api/v1/auth'],
            },
          ),
        );
        await expectLater(pendingRequest, throwsA(isA<DioException>()));

        expect(tokens.token, isNull);
        expect(tokens.refreshCookie, isNull);
      },
    );

    for (final statusCode in [403, 500]) {
      test('a refresh $statusCode preserves both credentials', () async {
        final tokens = await _tokens();
        final api = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
        final refresh = Dio(
          BaseOptions(baseUrl: _config.apiBaseUrl.toString()),
        );
        api.httpClientAdapter = _Adapter((request) async => _json(401, {}));
        refresh.httpClientAdapter = _Adapter(
          (request) async => _json(statusCode, {'detail': 'temporary failure'}),
        );
        api.interceptors.add(
          SessionInterceptor(
            apiDio: api,
            refreshDio: refresh,
            tokens: tokens,
            config: _config,
          ),
        );
        addTearDown(api.close);
        addTearDown(refresh.close);

        await expectLater(
          api.get<dynamic>('/api/v1/private/data'),
          throwsA(isA<DioException>()),
        );

        expect(tokens.token, 'old-access');
        expect(tokens.refreshCookie, 'refresh_token=old-refresh');
      });
    }

    test('a network failure from refresh preserves both credentials', () async {
      final tokens = await _tokens();
      final api = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
      final refresh = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
      api.httpClientAdapter = _Adapter((request) async => _json(401, {}));
      refresh.httpClientAdapter = _Adapter((request) async {
        throw DioException.connectionError(
          requestOptions: request,
          reason: 'offline test failure',
        );
      });
      api.interceptors.add(
        SessionInterceptor(
          apiDio: api,
          refreshDio: refresh,
          tokens: tokens,
          config: _config,
        ),
      );
      addTearDown(api.close);
      addTearDown(refresh.close);

      await expectLater(
        api.get<dynamic>('/api/v1/private/data'),
        throwsA(isA<DioException>()),
      );

      expect(tokens.token, 'old-access');
      expect(tokens.refreshCookie, 'refresh_token=old-refresh');
    });

    test(
      'captures the configured cookie among unrelated Set-Cookie headers',
      () async {
        final memory = _MemoryRefreshCredentialStore();
        final tokens = AccessTokenStore(secureStore: memory);
        final config = AppConfig(
          'dev',
          Uri.parse('https://mobile-api.example.test'),
          refreshCookieName: 'rtrack_rt',
        );
        final api = Dio(BaseOptions(baseUrl: config.apiBaseUrl.toString()));
        final refresh = Dio(BaseOptions(baseUrl: config.apiBaseUrl.toString()));
        api.httpClientAdapter = _Adapter(
          (request) async => _json(
            200,
            {
              'accessToken': 'issued-access',
              'expiresAt': '2030-01-01T00:00:00Z',
            },
            headers: {
              'set-cookie': [
                'analytics_id=unrelated; Path=/',
                'rtrack_rt=secret-cookie; Path=/api/v1/auth; HttpOnly; Secure',
              ],
            },
          ),
        );
        api.interceptors.add(
          SessionInterceptor(
            apiDio: api,
            refreshDio: refresh,
            tokens: tokens,
            config: config,
          ),
        );
        addTearDown(api.close);
        addTearDown(refresh.close);

        await api.post<dynamic>('/api/v1/auth/login');

        expect(tokens.refreshCookie, 'rtrack_rt=secret-cookie');
        expect(memory.value, 'rtrack_rt=secret-cookie');
      },
    );

    test('does not send refresh cookie to non-auth endpoints', () async {
      final tokens = await _tokens();
      final api = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
      final refresh = Dio(BaseOptions(baseUrl: _config.apiBaseUrl.toString()));
      api.httpClientAdapter = _Adapter((request) async {
        expect(request.headers.containsKey('Cookie'), isFalse);
        return _json(200, {'ok': true});
      });
      api.interceptors.add(
        SessionInterceptor(
          apiDio: api,
          refreshDio: refresh,
          tokens: tokens,
          config: _config,
        ),
      );
      addTearDown(api.close);
      addTearDown(refresh.close);

      await api.get<dynamic>('/api/v1/private/data');
    });
  });
}
