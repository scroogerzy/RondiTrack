import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/config/app_config.dart';
import 'package:ronditrack_mobile/core/network/access_token_store.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/core/network/safe_api_log_interceptor.dart';

class RecordingAdapter implements HttpClientAdapter {
  new({
    this.statusCode = 200,
    this.body = '{}',
    this.responseHeaders = const {},
  });

  final int statusCode;
  final String body;
  final Map<String, List<String>> responseHeaders;
  RequestOptions? lastRequest;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = options;
    requests.add(options);
    return ResponseBody.fromString(
      body,
      statusCode,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
        ...responseHeaders,
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('access token is attached to every API request', () async {
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig('dev', Uri.parse('http://10.0.2.2:8080')),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.read(accessTokenStoreProvider).token = 'test-access-token';
    final dio = container.read(apiDioProvider);
    final adapter = RecordingAdapter(
      body: '{"currentUserId":"user-1","stokvels":[]}',
    );
    dio.httpClientAdapter = adapter;

    await container.read(rondiApiProvider).home();

    expect(
      adapter.lastRequest?.headers['Authorization'],
      'Bearer test-access-token',
    );
  });

  test('403 is final and does not clear the signed-in token', () async {
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig('dev', Uri.parse('http://10.0.2.2:8080')),
        ),
      ],
    );
    addTearDown(container.dispose);
    final tokens = container.read(accessTokenStoreProvider);
    tokens.token = 'still-signed-in';
    final dio = container.read(apiDioProvider);
    dio.httpClientAdapter = RecordingAdapter(
      statusCode: 403,
      body: '{"detail":"Treasurer role required."}',
    );

    await expectLater(
      dio.get<dynamic>('/api/v1/stokvels/x/cycles/y/payout'),
      throwsA(isA<DioException>()),
    );
    expect(tokens.token, 'still-signed-in');
  });

  test('refresh cookie is kept by the in-memory client cookie jar', () async {
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig('dev', Uri.parse('http://10.0.2.2:8080')),
        ),
      ],
    );
    addTearDown(container.dispose);
    final dio = container.read(apiDioProvider);
    final adapter = RecordingAdapter(
      responseHeaders: {
        'set-cookie': [
          'refresh_token=refresh-secret; Path=/api/v1/auth; HttpOnly; SameSite=Strict',
        ],
      },
    );
    dio.httpClientAdapter = adapter;

    await dio.post<dynamic>('/api/v1/auth/login');
    await dio.post<dynamic>('/api/v1/auth/refresh');

    expect(adapter.requests, hasLength(2));
    expect(
      adapter.requests.last.headers['cookie'],
      contains('refresh_token=refresh-secret'),
    );
  });

  test(
    'safe interceptor never prints credentials, query, body or names',
    () async {
      final messages = <String>[];
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..interceptors.add(SafeApiLogInterceptor(write: messages.add))
        ..httpClientAdapter = RecordingAdapter();

      await dio.post<dynamic>(
        '/api/v1/contributions',
        queryParameters: {'memberName': 'Lerato Secret Name', 'amount': 'R500'},
        data: {'memberName': 'Lerato Secret Name', 'amountInCents': 50000},
        options: Options(
          headers: {
            'Authorization': 'Bearer do-not-log-token',
            'Cookie': 'refresh_token=do-not-log-cookie',
          },
        ),
      );

      final output = messages.join('\n');
      expect(output, contains('POST /api/v1/contributions'));
      expect(output, isNot(contains('do-not-log-token')));
      expect(output, isNot(contains('do-not-log-cookie')));
      expect(output, isNot(contains('Lerato Secret Name')));
      expect(output, isNot(contains('50000')));
      expect(output, isNot(contains('memberName')));
      expect(output, isNot(contains('amount')));
    },
  );
}
