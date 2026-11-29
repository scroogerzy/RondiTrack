import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ronditrack_mobile/core/auth/fake_auth.dart';
import 'package:ronditrack_mobile/core/data/app_data_mode.dart';
import 'package:ronditrack_mobile/core/money/cents.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/home/data/api_home_repository.dart';
import 'package:ronditrack_mobile/features/home/domain/home_models.dart';
import 'package:ronditrack_mobile/features/home/domain/home_repository.dart';
import 'package:ronditrack_mobile/features/stokvel/domain/stokvel_detail.dart';
import 'package:ronditrack_mobile/features/stokvel/domain/stokvel_status.dart';

part 'home_repository.g.dart';

enum DemoPersona { lerato, sibusiso, thabo, noMemberships }

class FakeHomeRepository implements HomeRepository {
  new({
    this.persona = DemoPersona.lerato,
    this.delay = const Duration(milliseconds: 250),
  });

  final DemoPersona persona;
  final Duration delay;
  static const _ubuntu = 'ubuntu-savings-club';
  static const _mzanzi = 'mzanzi-monthly-stokvel';

  Future<void> _wait() => Future<void>.delayed(delay);

  @override
  Future<AppResult<HomeResponse>> loadHome() async {
    await _wait();
    return Success(_homeData());
  }

  @override
  Future<AppResult<StokvelDetail?>> loadStokvel(String stokvelId) async {
    await _wait();
    final home = _homeData();
    StokvelHomeItem? item;
    for (final candidate in home.stokvels) {
      if (candidate.stokvelId == stokvelId) {
        item = candidate;
        break;
      }
    }
    if (item == null) return const Success(null);

    final isUbuntu = stokvelId == _ubuntu;
    final cycle = StokvelCycle(
      id: isUbuntu ? 'ubuntu-cycle-5' : 'mzanzi-cycle-5',
      periodNumber: item.currentCycle ?? 5,
      startDateUtc: DateTime.utc(2026, 11),
      endDateUtc: DateTime.utc(2026, 11, 30),
      targetAmountCents: Cents(isUbuntu ? 150000 : 100000),
      status: CycleStatus.open,
      totalCollectedCents: Cents(isUbuntu ? 100000 : 50000),
      amountDueCents: Cents(isUbuntu ? 150000 : 100000),
      version: 1,
    );
    final contributions = <StokvelContribution>[
      StokvelContribution(
        id: 'contribution-thabo-$stokvelId',
        userId: 'thabo@example.com',
        cycleId: cycle.id,
        amountCents: const Cents(50000),
        recordedAtUtc: DateTime.utc(2026, 11, 5),
      ),
      StokvelContribution(
        id: 'contribution-sibusiso-$stokvelId',
        userId: 'sibusiso@example.com',
        cycleId: cycle.id,
        amountCents: const Cents(50000),
        recordedAtUtc: DateTime.utc(2026, 11, 6),
      ),
    ];
    return Success(
      StokvelDetail(
        homeItem: item,
        currentUserId: home.currentUserId,
        currentCycle: cycle,
        contributions: contributions,
        stokvelVersion: 1,
        monthlyContributionCents: Cents(isUbuntu ? 15000 : 10000),
        rules: isUbuntu ? 'Monthly contributions' : 'Monthly savings',
        memberCount: isUbuntu ? 3 : 4,
      ),
    );
  }

  HomeResponse _homeData() {
    final stokvels = switch (persona) {
      DemoPersona.lerato => [
        _item(
          _ubuntu,
          'Ubuntu Savings Club',
          StokvelRole.treasurer,
          5,
          150000,
          0,
          0,
        ),
        _item(
          _mzanzi,
          'Mzanzi Monthly Stokvel',
          StokvelRole.member,
          5,
          50000,
          100000,
          25000,
        ),
      ],
      DemoPersona.sibusiso || DemoPersona.thabo => [
        _item(
          _ubuntu,
          'Ubuntu Savings Club',
          StokvelRole.member,
          5,
          50000,
          100000,
          0,
        ),
      ],
      DemoPersona.noMemberships => <StokvelHomeItem>[],
    };
    return HomeResponse(
      currentUserId: switch (persona) {
        DemoPersona.lerato => 'lerato@example.com',
        DemoPersona.sibusiso => 'sibusiso@example.com',
        DemoPersona.thabo => 'thabo@example.com',
        DemoPersona.noMemberships => 'empty-persona',
      },
      stokvels: stokvels,
    );
  }

  static StokvelHomeItem _item(
    String id,
    String name,
    StokvelRole role,
    int? cycle,
    int paid,
    int owed,
    int arrears,
  ) => StokvelHomeItem(
    stokvelId: id,
    name: name,
    role: role,
    currentCycle: cycle,
    amountPaidThisCycleCents: Cents(paid),
    amountOwedCents: Cents(owed),
    nextPayoutDateUtc: null,
    arrearsCents: Cents(arrears),
  );
}

@Riverpod(keepAlive: true)
HomeRepository homeRepository(Ref ref) {
  if (ref.watch(appDataModeProvider) == AppDataMode.api) {
    return ApiHomeRepository(ref.watch(rondiApiProvider));
  }

  final email = ref.watch(fakeAuthProvider).email;
  final persona = switch (email) {
    'sibusiso@example.com' => DemoPersona.sibusiso,
    'thabo@example.com' => DemoPersona.thabo,
    null => DemoPersona.noMemberships,
    _ => DemoPersona.lerato,
  };
  return FakeHomeRepository(persona: persona);
}
