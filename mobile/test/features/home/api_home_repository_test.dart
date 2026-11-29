import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/home/data/api_home_repository.dart';
import 'package:ronditrack_mobile/features/home/domain/home_models.dart';
import 'package:ronditrack_mobile/features/stokvel/domain/stokvel_detail.dart';
import 'package:ronditrack_mobile/features/stokvel/domain/stokvel_status.dart';

class ContractFixtureAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final body = switch (options.path) {
      '/api/v1/me/home' => {
        'currentUserId': 'user-1',
        'stokvels': [
          {
            'stokvelId': 'stokvel-1',
            'name': 'Ubuntu Savings Club',
            'role': 'Treasurer',
            'currentCycle': 5,
            'amountPaidThisCycleCents': 12500,
            'amountOwedCents': 2500,
            'nextPayoutDateUtc': '2026-12-01T00:00:00Z',
            'arrearsCents': 500,
          },
        ],
      },
      '/api/v1/stokvels/stokvel-1' => {
        'id': 'stokvel-1',
        'name': 'Ubuntu Savings Club',
        'monthlyContribution': 150.0,
        'rules': 'Monthly contributions',
        'memberCount': 3,
        'version': 7,
      },
      '/api/v1/stokvels/stokvel-1/cycles' => {
        'items': [
          {
            'id': 'cycle-5',
            'stokvelId': 'stokvel-1',
            'periodNumber': 5,
            'startDate': '2026-11-01',
            'endDate': '2026-11-30',
            'targetAmount': 1000.0,
            'version': 11,
            'payoutProcessedAtUtc': null,
            'closedAtUtc': null,
            'status': 'Open',
            'totalCollectedCents': 75000,
            'amountDueCents': 25000,
          },
        ],
        'nextPageToken': '',
        'pageSize': 20,
      },
      '/api/v1/stokvels/stokvel-1/cycles/cycle-5' => {
        'id': 'cycle-5',
        'stokvelId': 'stokvel-1',
        'periodNumber': 5,
        'startDate': '2026-11-01',
        'endDate': '2026-11-30',
        'targetAmount': 1000.0,
        'version': 11,
        'payoutProcessedAtUtc': null,
        'closedAtUtc': null,
        'status': 'Open',
        'totalCollectedCents': 75000,
        'amountDueCents': 25000,
      },
      '/api/v1/stokvels/stokvel-1/cycles/cycle-5/contributions' => {
        'items': [
          {
            'id': 'contribution-1',
            'stokvelId': 'stokvel-1',
            'userId': 'user-1',
            'cycle': 5,
            'cycleId': 'cycle-5',
            'amount': 125.5,
            'recordedAt': '2026-11-05T10:30:00Z',
          },
        ],
        'nextPageToken': '',
        'pageSize': 20,
      },
      _ => throw StateError('Unexpected API fixture path: ${options.path}'),
    };

    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('API repository maps wire fields into domain values', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://fixture.local'))
      ..httpClientAdapter = ContractFixtureAdapter();
    final repository = ApiHomeRepository(RondiApi(dio));

    final homeResult = await repository.loadHome();
    expect(homeResult, isA<Success<HomeResponse>>());
    final home = (homeResult as Success<HomeResponse>).value;
    final item = home.stokvels.single;
    expect(home.currentUserId, 'user-1');
    expect(item.role, StokvelRole.treasurer);
    expect(item.amountPaidThisCycleCents.value, 12500);
    expect(item.amountOwedCents.value, 2500);
    expect(item.arrearsCents.value, 500);

    final detailResult = await repository.loadStokvel('stokvel-1');
    expect(detailResult, isA<Success<StokvelDetail?>>());
    final detail = (detailResult as Success<StokvelDetail?>).value!;
    expect(detail.stokvelVersion, 7);
    expect(detail.monthlyContributionCents.value, 15000);
    expect(detail.rules, 'Monthly contributions');
    expect(detail.memberCount, 3);
    expect(detail.nextCyclePageToken, isNull);
    expect(detail.nextContributionPageToken, isNull);
    expect(detail.currentCycle!.version, 11);
    expect(detail.currentCycle!.status, CycleStatus.open);
    expect(detail.currentCycle!.targetAmountCents.value, 100000);
    expect(detail.currentCycle!.startDateUtc, DateTime.utc(2026, 11));
    expect(detail.contributions.single.amountCents.value, 12550);
    expect(detail.contributions.single.stokvelId, 'stokvel-1');
    expect(detail.contributions.single.cycleNumber, 5);
    expect(
      detail.contributions.single.recordedAtUtc,
      DateTime.utc(2026, 11, 5, 10, 30),
    );
  });
}
