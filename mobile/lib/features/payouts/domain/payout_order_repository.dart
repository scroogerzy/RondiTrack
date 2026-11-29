import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/features/payouts/domain/payout_order.dart';

abstract interface class PayoutOrderRepository {
  Future<AppResult<PayoutOrder?>> load(String stokvelId, String cycleId);
  Future<AppResult<void>> recordPayout(String stokvelId, String cycleId);
}
