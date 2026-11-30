import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/invites/data/invite_repository.dart';

class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter(this.body);

  final Map<String, Object?> body;
  RequestOptions? request;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    request = options;
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test(
    'preview calls the public invite endpoint and maps its response',
    () async {
      final adapter = _RecordingAdapter({
        'stokvelId': 'bdb24db7-00d9-4f4f-a8d4-2a1322b3b501',
        'stokvelName': 'Ubuntu Savings Club',
        'rules': 'Monthly contributions',
        'contributionAmount': 150.0,
        'schedule': '2026-11-01 to 2026-11-30',
        'memberCount': 8,
      });
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..httpClientAdapter = adapter;
      addTearDown(dio.close);
      final repository = ApiInviteRepository(RondiApi(dio));

      final preview = await repository.preview('INVITE-42');

      expect(adapter.request?.method, 'GET');
      expect(adapter.request?.path, '/api/v1/invites/INVITE-42');
      expect(preview.stokvelName, 'Ubuntu Savings Club');
      expect(preview.contributionAmountCents.value, 15000);
      expect(preview.memberCount, 8);
    },
  );

  test(
    'join posts to the invite join endpoint and requires joined true',
    () async {
      final adapter = _RecordingAdapter({
        'stokvelId': 'bdb24db7-00d9-4f4f-a8d4-2a1322b3b501',
        'joined': true,
      });
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.test'))
        ..httpClientAdapter = adapter;
      addTearDown(dio.close);
      final repository = ApiInviteRepository(RondiApi(dio));

      await repository.join('INVITE-42');

      expect(adapter.request?.method, 'POST');
      expect(adapter.request?.path, '/api/v1/invites/INVITE-42/join');
    },
  );
}
