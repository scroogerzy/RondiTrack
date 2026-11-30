import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/activity/data/activity_repository.dart';
import 'package:ronditrack_mobile/features/activity/domain/activity_item.dart';

class ApiActivityRepository implements ActivityRepository {
  new(this.api);
  final RondiApi api;

  @override
  Future<List<ActivityItem>> loadActivity() async {
    try {
      final page = await api.activity();
      return (page['items'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map((item) {
            return ActivityItem(
              title: item['summary'] as String? ?? '',
              detail: item['stokvelName'] as String? ?? '',
              when: DateTime.parse(item['occurredAtUtc'].toString()).toUtc(),
            );
          })
          .toList();
    } catch (error) {
      throw mapFailure(error);
    }
  }
}

final apiActivityRepositoryProvider = Provider<ApiActivityRepository>(
  (ref) => ApiActivityRepository(ref.watch(rondiApiProvider)),
);

final FutureProvider<List<ActivityItem>> apiActivityFeedProvider =
    FutureProvider((ref) {
      return ref.watch(apiActivityRepositoryProvider).loadActivity();
    });
