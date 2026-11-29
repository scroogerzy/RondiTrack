import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/features/home/data/home_repository.dart';
import 'package:ronditrack_mobile/features/home/domain/home_models.dart';
import 'package:ronditrack_mobile/features/stokvel/domain/stokvel_detail.dart';

part 'home_controller.g.dart';

@riverpod
class HomeController extends _$HomeController {
  @override
  Future<HomeResponse> build() async =>
      (await ref.watch(homeRepositoryProvider).loadHome()).unwrap();

  Future<void> refresh() async {
    final previousData = state.asData?.value;
    if (previousData != null) state = AsyncData(previousData);
    try {
      state = AsyncData(
        (await ref.read(homeRepositoryProvider).loadHome()).unwrap(),
      );
    } on Object catch (error, stack) {
      if (previousData == null) {
        state = AsyncError(error, stack);
      } else {
        state = AsyncData(previousData);
      }
    }
  }
}

@riverpod
Future<StokvelDetail?> stokvelDetail(Ref ref, String stokvelId) async =>
    (await ref.watch(homeRepositoryProvider).loadStokvel(stokvelId)).unwrap();
