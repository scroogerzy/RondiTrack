import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/home/data/api_home_repository.dart';
import 'package:ronditrack_mobile/features/stokvel/domain/stokvel_detail.dart';

class NotFoundAdapter implements HttpClientAdapter {
  RequestOptions? request;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    request = options;
    return ResponseBody.fromString(
      '{"status":404,"detail":"Stokvel was not found."}',
      404,
      headers: {
        Headers.contentTypeHeader: ['application/problem+json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test(
    'a non-member stokvel is requested from the API and shown as Not found',
    () async {
      final dio = Dio(BaseOptions(baseUrl: 'https://fixture.local'));
      final adapter = NotFoundAdapter();
      dio.httpClientAdapter = adapter;
      final repository = ApiHomeRepository(RondiApi(dio));

      final result = await repository.loadStokvel('private-stokvel');

      expect(result, isA<Success<StokvelDetail?>>());
      expect((result as Success<StokvelDetail?>).value, isNull);
      expect(adapter.request?.path, '/api/v1/stokvels/private-stokvel');
    },
  );
}
