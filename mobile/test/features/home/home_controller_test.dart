import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/features/home/data/home_repository.dart';
import 'package:ronditrack_mobile/features/home/presentation/home_controller.dart';
import 'package:ronditrack_mobile/features/stokvel/domain/stokvel_status.dart';

void main() {
  test(
    'home uses a fresh container and the API-aligned Lerato persona',
    () async {
      final container = ProviderContainer(
        overrides: [
          homeRepositoryProvider.overrideWith(
            (ref) => FakeHomeRepository(delay: Duration.zero),
          ),
        ],
      );
      addTearDown(container.dispose);
      final result = await container.read(homeControllerProvider.future);
      expect(result.stokvels, hasLength(2));
      expect(result.stokvels.first.role, StokvelRole.treasurer);
      expect(result.stokvels.last.role, StokvelRole.member);
    },
  );

  test('Lerato has different roles in two stokvel memberships', () async {
    final repository = FakeHomeRepository(delay: Duration.zero);
    final home = (await repository.loadHome()).unwrap();
    expect(home.stokvels.map((item) => item.role), [
      StokvelRole.treasurer,
      StokvelRole.member,
    ]);
    expect(home.stokvels.map((item) => item.name), [
      'Ubuntu Savings Club',
      'Mzanzi Monthly Stokvel',
    ]);
  });

  test(
    'Sibusiso and Thabo are Ubuntu members in the API seed matrix',
    () async {
      for (final persona in [DemoPersona.sibusiso, DemoPersona.thabo]) {
        final home = (await FakeHomeRepository(
          persona: persona,
          delay: Duration.zero,
        ).loadHome()).unwrap();
        expect(home.stokvels, hasLength(1));
        expect(home.stokvels.single.name, 'Ubuntu Savings Club');
        expect(home.stokvels.single.role, StokvelRole.member);
      }
    },
  );

  test('empty persona has no memberships', () async {
    final home = (await FakeHomeRepository(
      persona: DemoPersona.noMemberships,
      delay: Duration.zero,
    ).loadHome()).unwrap();
    expect(home.stokvels, isEmpty);
  });

  test(
    'detail is keyed by stokvel id and hides nonmember as missing',
    () async {
      final container = ProviderContainer(
        overrides: [
          homeRepositoryProvider.overrideWith(
            (ref) => FakeHomeRepository(delay: Duration.zero),
          ),
        ],
      );
      addTearDown(container.dispose);
      final detail = await container.read(
        stokvelDetailProvider('ubuntu-savings-club').future,
      );
      expect(detail?.homeItem.name, 'Ubuntu Savings Club');
      expect(detail?.currentCycle?.periodNumber, 5);
      expect(detail?.currentCycle?.status, CycleStatus.open);
      expect(
        await container.read(stokvelDetailProvider('not-member').future),
        isNull,
      );
    },
  );
}
