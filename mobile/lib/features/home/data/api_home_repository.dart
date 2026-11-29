import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ronditrack_mobile/core/money/cents.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/core/network/data/api_contract_models.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/home/domain/home_models.dart';
import 'package:ronditrack_mobile/features/home/domain/home_repository.dart';
import 'package:ronditrack_mobile/features/stokvel/domain/stokvel_detail.dart';
import 'package:ronditrack_mobile/features/stokvel/domain/stokvel_status.dart';

class ApiHomeRepository implements HomeRepository {
  new(this.api);
  final RondiApi api;

  DateTime _saDate(DateTime value) {
    // API dates are instants. The domain stores the South African calendar
    // date as a UTC-midnight date-only value, independent of device timezone.
    final sa = value.toUtc().add(const Duration(hours: 2));
    return DateTime.utc(sa.year, sa.month, sa.day);
  }

  @override
  Future<AppResult<HomeResponse>> loadHome() async {
    try {
      final dto = ApiHomeResponse.fromJson(await api.home());
      return Success(
        HomeResponse(
          currentUserId: dto.currentUserId,
          stokvels: dto.stokvels
              .map(
                (item) => StokvelHomeItem(
                  stokvelId: item.stokvelId,
                  name: item.name,
                  role: StokvelRole.fromApi(item.role),
                  currentCycle: item.currentCycle,
                  amountPaidThisCycleCents: Cents(
                    item.amountPaidThisCycleCents,
                  ),
                  amountOwedCents: Cents(item.amountOwedCents),
                  nextPayoutDateUtc: item.nextPayoutDateUtc?.toUtc(),
                  arrearsCents: Cents(item.arrearsCents),
                ),
              )
              .toList(growable: false),
        ),
      );
    } on Object catch (error) {
      return Failed(mapFailure(error));
    }
  }

  @override
  Future<AppResult<StokvelDetail?>> loadStokvel(String stokvelId) async {
    try {
      // Ask the API before consulting /me/home. Membership-protected resources
      // are deliberately returned as 404 for non-members, exactly as for an
      // unknown ID; do not hide a non-membership locally.
      final stokvelDto = ApiStokvelResponse.fromJson(
        await api.stokvel(stokvelId),
      );
      final home = (await loadHome()).unwrap();
      final item = home.stokvels
          .where((entry) => entry.stokvelId == stokvelId)
          .firstOrNull;
      if (item == null) return const Success(null);
      final pageDto = ApiCyclePageResponse.fromJson(
        await api.cycles(stokvelId),
      );
      final cycleCursor = ApiPageCursor(pageDto.nextPageToken);
      final cycleDto = pageDto.items
          .where((cycle) => cycle.periodNumber == item.currentCycle)
          .firstOrNull;
      if (cycleDto == null) {
        return Success(
          StokvelDetail(
            homeItem: item,
            currentUserId: home.currentUserId,
            currentCycle: null,
            contributions: const [],
            stokvelVersion: stokvelDto.version,
            monthlyContributionCents: Cents(
              (stokvelDto.monthlyContribution * 100).round(),
            ),
            rules: stokvelDto.rules,
            memberCount: stokvelDto.memberCount,
            nextCyclePageToken: cycleCursor.nextRequestToken,
          ),
        );
      }

      final cycle = ApiCycleResponse.fromJson(
        await api.cycle(stokvelId, cycleDto.id),
      );
      final contributionPage = ApiContributionPageResponse.fromJson(
        await api.contributions(stokvelId, cycle.id),
      );
      // The required empty string is the API's end marker; null/missing are
      // not substituted. Store the normalized token for the next request.
      final contributionCursor = ApiPageCursor(contributionPage.nextPageToken);
      final contributions = contributionPage.items
          .map(
            (value) => StokvelContribution(
              id: value.id,
              userId: value.userId,
              cycleId: value.cycleId,
              amountCents: Cents((value.amount * 100).round()),
              stokvelId: value.stokvelId,
              cycleNumber: value.cycle,
              recordedAtUtc: value.recordedAt.toUtc(),
            ),
          )
          .toList(growable: false);

      return Success(
        StokvelDetail(
          homeItem: item,
          currentUserId: home.currentUserId,
          currentCycle: StokvelCycle(
            id: cycle.id,
            periodNumber: cycle.periodNumber,
            startDateUtc: _saDate(cycle.startDate),
            endDateUtc: _saDate(cycle.endDate),
            targetAmountCents: Cents((cycle.targetAmount * 100).round()),
            status: CycleStatus.fromApi(cycle.status),
            totalCollectedCents: Cents(cycle.totalCollectedCents),
            amountDueCents: Cents(cycle.amountDueCents),
            version: cycle.version,
            closedAtUtc: cycle.closedAtUtc?.toUtc(),
            payoutProcessedAtUtc: cycle.payoutProcessedAtUtc?.toUtc(),
          ),
          contributions: contributions,
          stokvelVersion: stokvelDto.version,
          monthlyContributionCents: Cents(
            (stokvelDto.monthlyContribution * 100).round(),
          ),
          rules: stokvelDto.rules,
          memberCount: stokvelDto.memberCount,
          nextCyclePageToken: cycleCursor.nextRequestToken,
          nextContributionPageToken: contributionCursor.nextRequestToken,
        ),
      );
    } on Object catch (error) {
      final failure = mapFailure(error);
      if (failure is NotFoundFailure) return const Success(null);
      return Failed(failure);
    }
  }
}

final apiHomeRepositoryProvider = Provider<HomeRepository>(
  (ref) => ApiHomeRepository(ref.watch(rondiApiProvider)),
);
