import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_contract_models.freezed.dart';
part 'api_contract_models.g.dart';

/// OpenAPI DTOs live only in the data layer. Domain and presentation code must
/// use the app's domain models instead of these wire representations.
@freezed
abstract class ApiHomeResponse with _$ApiHomeResponse {
  const factory({
    required String currentUserId,
    required List<ApiStokvelHomeItem> stokvels,
  }) = _ApiHomeResponse;

  factory fromJson(Map<String, dynamic> json) =>
      _$ApiHomeResponseFromJson(json);
}

@freezed
abstract class ApiStokvelHomeItem with _$ApiStokvelHomeItem {
  const factory({
    required String stokvelId,
    required String name,
    required String role,
    required int? currentCycle,
    required int amountPaidThisCycleCents,
    required int amountOwedCents,
    required DateTime? nextPayoutDateUtc,
    required int arrearsCents,
  }) = _ApiStokvelHomeItem;

  factory fromJson(Map<String, dynamic> json) =>
      _$ApiStokvelHomeItemFromJson(json);
}

@freezed
abstract class ApiStokvelResponse with _$ApiStokvelResponse {
  const factory({
    required String id,
    required String name,
    required double monthlyContribution,
    required String rules,
    required int memberCount,
    required int version,
  }) = _ApiStokvelResponse;

  factory fromJson(Map<String, dynamic> json) =>
      _$ApiStokvelResponseFromJson(json);
}

@freezed
abstract class ApiCycleResponse with _$ApiCycleResponse {
  const factory({
    required String id,
    required String stokvelId,
    required int periodNumber,
    required DateTime startDate,
    required DateTime endDate,
    required double targetAmount,
    required int version,
    required DateTime? payoutProcessedAtUtc,
    required DateTime? closedAtUtc,
    required String status,
    required int totalCollectedCents,
    required int amountDueCents,
  }) = _ApiCycleResponse;

  factory fromJson(Map<String, dynamic> json) =>
      _$ApiCycleResponseFromJson(json);
}

@freezed
abstract class ApiContributionResponse with _$ApiContributionResponse {
  const factory({
    required String id,
    required String stokvelId,
    required String userId,
    required int cycle,
    required String cycleId,
    required double amount,
    required DateTime recordedAt,
  }) = _ApiContributionResponse;

  factory fromJson(Map<String, dynamic> json) =>
      _$ApiContributionResponseFromJson(json);
}

@freezed
abstract class ApiActivityFeedItemResponse with _$ApiActivityFeedItemResponse {
  const factory({
    required String id,
    required String stokvelId,
    required String stokvelName,
    required String type,
    required DateTime occurredAtUtc,
    required String summary,
    required String? relatedUserId,
    required String? relatedUserName,
    required int? amountInCents,
    required int? cycleNumber,
  }) = _ApiActivityFeedItemResponse;

  factory fromJson(Map<String, dynamic> json) =>
      _$ApiActivityFeedItemResponseFromJson(json);
}

@freezed
abstract class ApiActivityFeedPageResponse with _$ApiActivityFeedPageResponse {
  const factory({
    required List<ApiActivityFeedItemResponse> items,
    required String nextPageToken,
    required int pageSize,
  }) = _ApiActivityFeedPageResponse;

  factory fromJson(Map<String, dynamic> json) =>
      _$ApiActivityFeedPageResponseFromJson(json);
}

@freezed
abstract class ApiCyclePageResponse with _$ApiCyclePageResponse {
  const factory({
    required List<ApiCycleResponse> items,
    required String nextPageToken,
    required int pageSize,
  }) = _ApiCyclePageResponse;

  factory fromJson(Map<String, dynamic> json) =>
      _$ApiCyclePageResponseFromJson(json);
}

@freezed
abstract class ApiContributionPageResponse with _$ApiContributionPageResponse {
  const factory({
    required List<ApiContributionResponse> items,
    required String nextPageToken,
    required int pageSize,
  }) = _ApiContributionPageResponse;

  factory fromJson(Map<String, dynamic> json) =>
      _$ApiContributionPageResponseFromJson(json);
}

@freezed
abstract class ApiPayoutOrderResponse with _$ApiPayoutOrderResponse {
  const factory({
    required String stokvelId,
    required String cycleId,
    required int cycleNumber,
    required List<ApiPayoutOrderEntryResponse> entries,
  }) = _ApiPayoutOrderResponse;

  factory fromJson(Map<String, dynamic> json) =>
      _$ApiPayoutOrderResponseFromJson(json);
}

@freezed
abstract class ApiPayoutOrderEntryResponse with _$ApiPayoutOrderEntryResponse {
  const factory({
    required String memberId,
    required String memberName,
    required int position,
    required int amountInCents,
    required DateTime payoutDateUtc,
    required String status,
  }) = _ApiPayoutOrderEntryResponse;

  factory fromJson(Map<String, dynamic> json) =>
      _$ApiPayoutOrderEntryResponseFromJson(json);
}

/// API pages end with a required empty string, not null or a missing field.
class ApiPageCursor {
  const new(this.nextPageToken);

  final String nextPageToken;
  bool get hasMore => nextPageToken.isNotEmpty;
  String? get nextRequestToken => hasMore ? nextPageToken : null;
}
