import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ronditrack_mobile/core/auth/fake_auth.dart';
import 'package:ronditrack_mobile/core/data/app_data_mode.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/activity/data/api_activity_repository.dart';
import 'package:ronditrack_mobile/features/activity/domain/activity_item.dart';

part 'activity_repository.g.dart';

abstract interface class ActivityRepository {
  Future<AppResult<ActivityFeed>> loadActivity({String? pageToken});
}

class FakeActivityRepository implements ActivityRepository {
  const new(this.email);
  final String? email;

  @override
  Future<AppResult<ActivityFeed>> loadActivity({String? pageToken}) async {
    if (email == null) {
      return const Success(ActivityFeed(items: [], nextPageToken: null));
    }
    final items = <ActivityItem>[
      ActivityItem(
        title: 'Contribution recorded',
        detail: 'Ubuntu Savings Club',
        type: ActivityType.contribution,
        when: DateTime.utc(2026, 11, 6),
      ),
      ActivityItem(
        title: 'Cycle opened',
        detail: 'Ubuntu Savings Club · Cycle 5',
        when: DateTime.utc(2026, 11),
      ),
      if (email == 'lerato@example.com')
        ActivityItem(
          title: 'Membership role',
          detail: 'Treasurer · Mzanzi Monthly Stokvel',
          type: ActivityType.memberJoined,
          when: DateTime.utc(2026, 10, 28),
        ),
    ];
    return Success(ActivityFeed(items: items, nextPageToken: null));
  }
}

@Riverpod(keepAlive: true)
ActivityRepository activityRepository(Ref ref) =>
    ref.watch(appDataModeProvider) == AppDataMode.api
    ? ApiActivityRepository(ref.watch(rondiApiProvider))
    : FakeActivityRepository(ref.watch(fakeAuthProvider).email);

@riverpod
Future<ActivityFeed> activityFeed(Ref ref) async =>
    (await ref.watch(activityRepositoryProvider).loadActivity()).unwrap();
