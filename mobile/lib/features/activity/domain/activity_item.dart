import 'package:ronditrack_mobile/core/money/cents.dart';

enum ActivityType {
  contribution,
  payout,
  memberJoined,
  unknown;

  static ActivityType fromApi(String? value) => switch (value) {
    'Contribution' => contribution,
    'Payout' => payout,
    'MemberJoined' => memberJoined,
    _ => unknown,
  };
}

class ActivityItem {
  const new({
    required this.title,
    required this.detail,
    required this.when,
    this.type = ActivityType.unknown,
    this.stokvelId = '',
    this.stokvelName = '',
    this.relatedUserId,
    this.relatedUserName,
    this.amountCents,
    this.cycleNumber,
  });

  final String title;
  final String detail;
  final DateTime when;
  final ActivityType type;
  final String stokvelId;
  final String stokvelName;
  final String? relatedUserId;
  final String? relatedUserName;
  final Cents? amountCents;
  final int? cycleNumber;
}

class ActivityFeed {
  const new({required this.items, required this.nextPageToken});

  final List<ActivityItem> items;

  /// Null means the API's required empty-string end marker was received.
  final String? nextPageToken;

  bool get hasMore => nextPageToken != null && nextPageToken!.isNotEmpty;
}
