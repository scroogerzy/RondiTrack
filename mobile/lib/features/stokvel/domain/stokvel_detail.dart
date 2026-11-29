import 'package:ronditrack_mobile/core/money/cents.dart';
import 'package:ronditrack_mobile/features/home/domain/home_models.dart';
import 'package:ronditrack_mobile/features/stokvel/domain/stokvel_status.dart';

/// Cycle data follows ContributionCycleResponse from the API.
class StokvelCycle {
  const new({
    required this.id,
    required this.periodNumber,
    required this.startDateUtc,
    required this.endDateUtc,
    required this.targetAmountCents,
    required this.status,
    required this.totalCollectedCents,
    required this.amountDueCents,
    this.version = 0,
    this.closedAtUtc,
    this.payoutProcessedAtUtc,
  });

  final String id;
  final int periodNumber;
  final DateTime startDateUtc;
  final DateTime endDateUtc;
  final Cents targetAmountCents;
  final CycleStatus status;
  final Cents totalCollectedCents;
  final Cents amountDueCents;

  /// API concurrency token. Send it back unchanged on an update.
  final int version;
  final DateTime? closedAtUtc;
  final DateTime? payoutProcessedAtUtc;
}

/// ContributionResponse has no status field. Keep only fields the API supplies.
class StokvelContribution {
  const new({
    required this.id,
    required this.userId,
    required this.cycleId,
    required this.amountCents,
    required this.recordedAtUtc,
    this.stokvelId = '',
    this.cycleNumber = 0,
  });

  final String id;
  final String userId;
  final String cycleId;
  final Cents amountCents;
  final String stokvelId;
  final int cycleNumber;
  final DateTime recordedAtUtc;
}

class StokvelDetail {
  const new({
    required this.homeItem,
    required this.currentUserId,
    required this.currentCycle,
    required this.contributions,
    this.stokvelVersion = 0,
    this.monthlyContributionCents = const Cents(0),
    this.rules = '',
    this.memberCount = 0,
    this.nextCyclePageToken,
    this.nextContributionPageToken,
  });

  final StokvelHomeItem homeItem;
  final String currentUserId;
  final StokvelCycle? currentCycle;
  final List<StokvelContribution> contributions;

  /// StokvelResponse.Version from the API.
  final int stokvelVersion;
  final Cents monthlyContributionCents;
  final String rules;
  final int memberCount;
  final String? nextCyclePageToken;
  final String? nextContributionPageToken;

  bool get hasOwnContribution =>
      contributions.any((contribution) => contribution.userId == currentUserId);

  Cents get ownContributionCents => Cents(
    contributions
        .where((contribution) => contribution.userId == currentUserId)
        .fold(
          0,
          (total, contribution) => total + contribution.amountCents.value,
        ),
  );
}
