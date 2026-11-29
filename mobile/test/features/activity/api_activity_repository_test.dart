import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/money/cents.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/activity/data/api_activity_repository.dart';
import 'package:ronditrack_mobile/features/activity/domain/activity_item.dart';

class ActivityFixtureAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    jsonEncode({
      'items': [
        {
          'id': 'event-1',
          'stokvelId': 'ubuntu',
          'stokvelName': 'Ubuntu Savings Club',
          'type': 'Contribution',
          'occurredAtUtc': '2026-11-06T08:00:00Z',
          'summary': 'Contribution recorded',
          'relatedUserId': 'lerato',
          'relatedUserName': 'Lerato',
          'amountInCents': 12500,
          'cycleNumber': 5,
        },
      ],
      'nextPageToken': '',
      'pageSize': 20,
    }),
    200,
    headers: {
      Headers.contentTypeHeader: ['application/json'],
    },
  );

  @override
  void close({bool force = false}) {}
}

void main() {
  test(
    'activity mapper converts event type, money and paging end marker',
    () async {
      final dio = Dio(BaseOptions(baseUrl: 'https://fixture.local'))
        ..httpClientAdapter = ActivityFixtureAdapter();
      final result = await ApiActivityRepository(RondiApi(dio)).loadActivity();

      expect(result, isA<Success<ActivityFeed>>());
      final feed = (result as Success<ActivityFeed>).value;
      final item = feed.items.single;
      expect(item.type, ActivityType.contribution);
      expect(item.amountCents, const Cents(12500));
      expect(item.relatedUserName, 'Lerato');
      expect(item.cycleNumber, 5);
      expect(feed.hasMore, isFalse);
      expect(feed.nextPageToken, isNull);
    },
  );

  test('unknown future activity type stays safe', () {
    expect(ActivityType.fromApi('FutureEvent'), ActivityType.unknown);
  });
}
