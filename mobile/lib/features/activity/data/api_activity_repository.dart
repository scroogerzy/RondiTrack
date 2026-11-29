import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ronditrack_mobile/core/money/cents.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/core/network/data/api_contract_models.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/activity/data/activity_repository.dart';
import 'package:ronditrack_mobile/features/activity/domain/activity_item.dart';

class ApiActivityRepository implements ActivityRepository {
  new(this.api);
  final RondiApi api;

  @override
  Future<AppResult<ActivityFeed>> loadActivity({String? pageToken}) async {
    try {
      final dto = ApiActivityFeedPageResponse.fromJson(
        await api.activity(pageToken: pageToken),
      );
      final cursor = ApiPageCursor(dto.nextPageToken);
      return Success(
        ActivityFeed(
          items: dto.items
              .map(
                (item) => ActivityItem(
                  title: item.summary,
                  detail: item.stokvelName,
                  when: item.occurredAtUtc.toUtc(),
                  type: ActivityType.fromApi(item.type),
                  stokvelId: item.stokvelId,
                  stokvelName: item.stokvelName,
                  relatedUserId: item.relatedUserId,
                  relatedUserName: item.relatedUserName,
                  amountCents: item.amountInCents == null
                      ? null
                      : Cents(item.amountInCents!),
                  cycleNumber: item.cycleNumber,
                ),
              )
              .toList(growable: false),
          nextPageToken: cursor.nextRequestToken,
        ),
      );
    } on Object catch (error) {
      return Failed(mapFailure(error));
    }
  }
}

final apiActivityRepositoryProvider = Provider<ApiActivityRepository>(
  (ref) => ApiActivityRepository(ref.watch(rondiApiProvider)),
);
