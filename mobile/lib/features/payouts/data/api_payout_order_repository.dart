import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ronditrack_mobile/core/money/cents.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/core/network/data/api_contract_models.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/payouts/domain/payout_order.dart';
import 'package:ronditrack_mobile/features/payouts/domain/payout_order_repository.dart';

class ApiPayoutOrderRepository implements PayoutOrderRepository {
  new(this.api);
  final RondiApi api;

  @override
  Future<AppResult<PayoutOrder?>> load(String stokvelId, String cycleId) async {
    try {
      final dto = ApiPayoutOrderResponse.fromJson(
        await api.payoutOrder(stokvelId, cycleId),
      );
      return Success(
        PayoutOrder(
          stokvelId: dto.stokvelId,
          cycleId: dto.cycleId,
          cycleNumber: dto.cycleNumber,
          entries: dto.entries
              .map(
                (item) => PayoutOrderEntry(
                  memberId: item.memberId,
                  memberName: item.memberName,
                  position: item.position,
                  amount: Cents(item.amountInCents),
                  payoutDateUtc: item.payoutDateUtc.toUtc(),
                  status: PayoutStatus.fromApi(item.status),
                ),
              )
              .toList(growable: false),
        ),
      );
    } on Object catch (error) {
      final failure = mapFailure(error);
      if (failure is NotFoundFailure) return const Success(null);
      return Failed(failure);
    }
  }

  @override
  Future<AppResult<void>> recordPayout(String stokvelId, String cycleId) async {
    try {
      await api.recordPayout(stokvelId: stokvelId, cycleId: cycleId);
      return const Success(null);
    } on Object catch (error) {
      return Failed(mapFailure(error));
    }
  }
}

final apiPayoutOrderRepositoryProvider = Provider<PayoutOrderRepository>(
  (ref) => ApiPayoutOrderRepository(ref.watch(rondiApiProvider)),
);
