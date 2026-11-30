import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ronditrack_mobile/core/money/cents.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/payouts/domain/payout_order.dart';
import 'package:ronditrack_mobile/features/payouts/domain/payout_order_repository.dart';

class ApiPayoutOrderRepository implements PayoutOrderRepository {
  new(this.api);
  final RondiApi api;

  @override
  Future<PayoutOrder?> load(String stokvelId, String cycleId) async {
    try {
      final json = await api.payoutOrder(stokvelId, cycleId);
      final entries = (json['entries'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map((item) {
            return PayoutOrderEntry(
              memberId: item['memberId'] as String,
              memberName: item['memberName'] as String,
              position: (item['position'] as num).toInt(),
              amount: Cents((item['amountInCents'] as num).toInt()),
              payoutDateUtc: DateTime.parse(item['payoutDateUtc'].toString())
                  .toUtc(),
              status: PayoutStatus.fromApi(item['status']?.toString() ?? ''),
            );
          })
          .toList();

      return PayoutOrder(
        stokvelId: json['stokvelId'] as String,
        cycleId: json['cycleId'] as String,
        cycleNumber: (json['cycleNumber'] as num).toInt(),
        entries: entries,
      );
    } catch (error) {
      throw mapFailure(error);
    }
  }
}

final apiPayoutOrderRepositoryProvider = Provider<PayoutOrderRepository>(
  (ref) => ApiPayoutOrderRepository(ref.watch(rondiApiProvider)),
);
