// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_contract_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApiHomeResponse _$ApiHomeResponseFromJson(Map<String, dynamic> json) =>
    _ApiHomeResponse(
      currentUserId: json['currentUserId'] as String,
      stokvels: (json['stokvels'] as List<dynamic>)
          .map((e) => ApiStokvelHomeItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ApiHomeResponseToJson(_ApiHomeResponse instance) =>
    <String, dynamic>{
      'currentUserId': instance.currentUserId,
      'stokvels': instance.stokvels,
    };

_ApiStokvelHomeItem _$ApiStokvelHomeItemFromJson(Map<String, dynamic> json) =>
    _ApiStokvelHomeItem(
      stokvelId: json['stokvelId'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
      currentCycle: (json['currentCycle'] as num?)?.toInt(),
      amountPaidThisCycleCents: (json['amountPaidThisCycleCents'] as num)
          .toInt(),
      amountOwedCents: (json['amountOwedCents'] as num).toInt(),
      nextPayoutDateUtc: json['nextPayoutDateUtc'] == null
          ? null
          : DateTime.parse(json['nextPayoutDateUtc'] as String),
      arrearsCents: (json['arrearsCents'] as num).toInt(),
    );

Map<String, dynamic> _$ApiStokvelHomeItemToJson(_ApiStokvelHomeItem instance) =>
    <String, dynamic>{
      'stokvelId': instance.stokvelId,
      'name': instance.name,
      'role': instance.role,
      'currentCycle': instance.currentCycle,
      'amountPaidThisCycleCents': instance.amountPaidThisCycleCents,
      'amountOwedCents': instance.amountOwedCents,
      'nextPayoutDateUtc': instance.nextPayoutDateUtc?.toIso8601String(),
      'arrearsCents': instance.arrearsCents,
    };

_ApiStokvelResponse _$ApiStokvelResponseFromJson(Map<String, dynamic> json) =>
    _ApiStokvelResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      monthlyContribution: (json['monthlyContribution'] as num).toDouble(),
      rules: json['rules'] as String,
      memberCount: (json['memberCount'] as num).toInt(),
      version: (json['version'] as num).toInt(),
    );

Map<String, dynamic> _$ApiStokvelResponseToJson(_ApiStokvelResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'monthlyContribution': instance.monthlyContribution,
      'rules': instance.rules,
      'memberCount': instance.memberCount,
      'version': instance.version,
    };

_ApiCycleResponse _$ApiCycleResponseFromJson(Map<String, dynamic> json) =>
    _ApiCycleResponse(
      id: json['id'] as String,
      stokvelId: json['stokvelId'] as String,
      periodNumber: (json['periodNumber'] as num).toInt(),
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      targetAmount: (json['targetAmount'] as num).toDouble(),
      version: (json['version'] as num).toInt(),
      payoutProcessedAtUtc: json['payoutProcessedAtUtc'] == null
          ? null
          : DateTime.parse(json['payoutProcessedAtUtc'] as String),
      closedAtUtc: json['closedAtUtc'] == null
          ? null
          : DateTime.parse(json['closedAtUtc'] as String),
      status: json['status'] as String,
      totalCollectedCents: (json['totalCollectedCents'] as num).toInt(),
      amountDueCents: (json['amountDueCents'] as num).toInt(),
    );

Map<String, dynamic> _$ApiCycleResponseToJson(_ApiCycleResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'stokvelId': instance.stokvelId,
      'periodNumber': instance.periodNumber,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'targetAmount': instance.targetAmount,
      'version': instance.version,
      'payoutProcessedAtUtc': instance.payoutProcessedAtUtc?.toIso8601String(),
      'closedAtUtc': instance.closedAtUtc?.toIso8601String(),
      'status': instance.status,
      'totalCollectedCents': instance.totalCollectedCents,
      'amountDueCents': instance.amountDueCents,
    };

_ApiContributionResponse _$ApiContributionResponseFromJson(
  Map<String, dynamic> json,
) => _ApiContributionResponse(
  id: json['id'] as String,
  stokvelId: json['stokvelId'] as String,
  userId: json['userId'] as String,
  cycle: (json['cycle'] as num).toInt(),
  cycleId: json['cycleId'] as String,
  amount: (json['amount'] as num).toDouble(),
  recordedAt: DateTime.parse(json['recordedAt'] as String),
);

Map<String, dynamic> _$ApiContributionResponseToJson(
  _ApiContributionResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'stokvelId': instance.stokvelId,
  'userId': instance.userId,
  'cycle': instance.cycle,
  'cycleId': instance.cycleId,
  'amount': instance.amount,
  'recordedAt': instance.recordedAt.toIso8601String(),
};

_ApiActivityFeedItemResponse _$ApiActivityFeedItemResponseFromJson(
  Map<String, dynamic> json,
) => _ApiActivityFeedItemResponse(
  id: json['id'] as String,
  stokvelId: json['stokvelId'] as String,
  stokvelName: json['stokvelName'] as String,
  type: json['type'] as String,
  occurredAtUtc: DateTime.parse(json['occurredAtUtc'] as String),
  summary: json['summary'] as String,
  relatedUserId: json['relatedUserId'] as String?,
  relatedUserName: json['relatedUserName'] as String?,
  amountInCents: (json['amountInCents'] as num?)?.toInt(),
  cycleNumber: (json['cycleNumber'] as num?)?.toInt(),
);

Map<String, dynamic> _$ApiActivityFeedItemResponseToJson(
  _ApiActivityFeedItemResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'stokvelId': instance.stokvelId,
  'stokvelName': instance.stokvelName,
  'type': instance.type,
  'occurredAtUtc': instance.occurredAtUtc.toIso8601String(),
  'summary': instance.summary,
  'relatedUserId': instance.relatedUserId,
  'relatedUserName': instance.relatedUserName,
  'amountInCents': instance.amountInCents,
  'cycleNumber': instance.cycleNumber,
};

_ApiActivityFeedPageResponse _$ApiActivityFeedPageResponseFromJson(
  Map<String, dynamic> json,
) => _ApiActivityFeedPageResponse(
  items: (json['items'] as List<dynamic>)
      .map(
        (e) => ApiActivityFeedItemResponse.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  nextPageToken: json['nextPageToken'] as String,
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$ApiActivityFeedPageResponseToJson(
  _ApiActivityFeedPageResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'nextPageToken': instance.nextPageToken,
  'pageSize': instance.pageSize,
};

_ApiCyclePageResponse _$ApiCyclePageResponseFromJson(
  Map<String, dynamic> json,
) => _ApiCyclePageResponse(
  items: (json['items'] as List<dynamic>)
      .map((e) => ApiCycleResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextPageToken: json['nextPageToken'] as String,
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$ApiCyclePageResponseToJson(
  _ApiCyclePageResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'nextPageToken': instance.nextPageToken,
  'pageSize': instance.pageSize,
};

_ApiContributionPageResponse _$ApiContributionPageResponseFromJson(
  Map<String, dynamic> json,
) => _ApiContributionPageResponse(
  items: (json['items'] as List<dynamic>)
      .map((e) => ApiContributionResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextPageToken: json['nextPageToken'] as String,
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$ApiContributionPageResponseToJson(
  _ApiContributionPageResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'nextPageToken': instance.nextPageToken,
  'pageSize': instance.pageSize,
};

_ApiPayoutOrderResponse _$ApiPayoutOrderResponseFromJson(
  Map<String, dynamic> json,
) => _ApiPayoutOrderResponse(
  stokvelId: json['stokvelId'] as String,
  cycleId: json['cycleId'] as String,
  cycleNumber: (json['cycleNumber'] as num).toInt(),
  entries: (json['entries'] as List<dynamic>)
      .map(
        (e) => ApiPayoutOrderEntryResponse.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$ApiPayoutOrderResponseToJson(
  _ApiPayoutOrderResponse instance,
) => <String, dynamic>{
  'stokvelId': instance.stokvelId,
  'cycleId': instance.cycleId,
  'cycleNumber': instance.cycleNumber,
  'entries': instance.entries,
};

_ApiPayoutOrderEntryResponse _$ApiPayoutOrderEntryResponseFromJson(
  Map<String, dynamic> json,
) => _ApiPayoutOrderEntryResponse(
  memberId: json['memberId'] as String,
  memberName: json['memberName'] as String,
  position: (json['position'] as num).toInt(),
  amountInCents: (json['amountInCents'] as num).toInt(),
  payoutDateUtc: DateTime.parse(json['payoutDateUtc'] as String),
  status: json['status'] as String,
);

Map<String, dynamic> _$ApiPayoutOrderEntryResponseToJson(
  _ApiPayoutOrderEntryResponse instance,
) => <String, dynamic>{
  'memberId': instance.memberId,
  'memberName': instance.memberName,
  'position': instance.position,
  'amountInCents': instance.amountInCents,
  'payoutDateUtc': instance.payoutDateUtc.toIso8601String(),
  'status': instance.status,
};
