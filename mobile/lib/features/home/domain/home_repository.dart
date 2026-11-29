import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/features/home/domain/home_models.dart';
import 'package:ronditrack_mobile/features/stokvel/domain/stokvel_detail.dart';

abstract interface class HomeRepository {
  Future<AppResult<HomeResponse>> loadHome();
  Future<AppResult<StokvelDetail?>> loadStokvel(String stokvelId);
}
