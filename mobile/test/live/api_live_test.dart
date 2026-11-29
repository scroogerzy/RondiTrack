// Run explicitly against a freshly seeded local API. Skipped during normal CI.
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/config/app_config.dart';
import 'package:ronditrack_mobile/core/data/app_data_mode.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/auth/auth_session.dart';

const _runLive = bool.fromEnvironment('RUN_LIVE_TESTS');
const _password = String.fromEnvironment('DEV_SEED_PASSWORD');
const _apiUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://localhost:8080',
);

void main() {
  test(
    'live seed personas, concealed membership and treasurer permission',
    skip: !_runLive || _password.isEmpty
        ? 'Set RUN_LIVE_TESTS=true and DEV_SEED_PASSWORD to run the API test.'
        : false,
    () async {
      final container = ProviderContainer(
        overrides: [
          appDataModeProvider.overrideWithValue(AppDataMode.api),
          appConfigProvider.overrideWithValue(
            AppConfig.fromValues(
              nativeFlavor: 'dev',
              environment: 'dev',
              rawUrl: _apiUrl,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      final auth = container.read(authSessionProvider.notifier);
      final api = container.read(rondiApiProvider);

      await auth.signIn('lerato@example.com', _password);
      final leratoHome = await api.home();
      final leratoStokvels = (leratoHome['stokvels'] as List)
          .cast<Map<String, dynamic>>();
      final ubuntu = leratoStokvels.singleWhere(
        (item) => item['name'] == 'Ubuntu Savings Club',
      );
      final mzanzi = leratoStokvels.singleWhere(
        (item) => item['name'] == 'Mzanzi Monthly Stokvel',
      );
      expect(ubuntu['role'], 'Treasurer');
      expect(mzanzi['role'], 'Member');

      await auth.signIn('sibusiso@example.com', _password);
      final sibusisoHome = await api.home();
      final sibusisoStokvels = (sibusisoHome['stokvels'] as List)
          .cast<Map<String, dynamic>>();
      expect(
        sibusisoStokvels.any(
          (item) => item['stokvelId'] == mzanzi['stokvelId'],
        ),
        isFalse,
      );
      await expectLater(
        api.stokvel(mzanzi['stokvelId'].toString()),
        throwsA(
          isA<DioException>().having(
            (error) => error.response?.statusCode,
            'status code',
            404,
          ),
        ),
      );

      // A wrong address is also a genuine API 404, not a mocked response.
      await expectLater(
        api.dio.get<dynamic>('/api/v1/__assignment_11_1_wrong_address'),
        throwsA(
          isA<DioException>().having(
            (error) => error.response?.statusCode,
            'status code',
            404,
          ),
        ),
      );

      await auth.signIn('thabo@example.com', _password);
      final thaboHome = await api.home();
      final thaboStokvels = (thaboHome['stokvels'] as List)
          .cast<Map<String, dynamic>>();
      final thaboUbuntu = thaboStokvels.singleWhere(
        (item) => item['stokvelId'] == ubuntu['stokvelId'],
      );
      expect(thaboUbuntu['role'], 'Member');

      final cycles = await api.cycles(ubuntu['stokvelId'].toString());
      final cycleItems = (cycles['items'] as List).cast<Map<String, dynamic>>();
      expect(
        cycleItems,
        isNotEmpty,
        reason: 'Fresh seed must include a cycle.',
      );
      final cycleId = cycleItems.first['id'].toString();
      await expectLater(
        api.recordPayout(
          stokvelId: ubuntu['stokvelId'].toString(),
          cycleId: cycleId,
        ),
        throwsA(
          isA<DioException>().having(
            (error) => error.response?.statusCode,
            'status code',
            403,
          ),
        ),
      );
      expect(
        container.read(authSessionProvider),
        isNotNull,
        reason: 'A 403 must not sign the member out.',
      );
    },
  );
}
