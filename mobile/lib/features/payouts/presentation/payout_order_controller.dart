import 'package:riverpod/src/providers/future_provider.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/features/payouts/data/payout_order_repository_provider.dart';
import 'package:ronditrack_mobile/features/payouts/domain/payout_order.dart';

final FutureProviderFamily<PayoutOrder?, ({String cycleId, String stokvelId})>
payoutOrderProvider =
    FutureProvider.family<PayoutOrder?, ({String stokvelId, String cycleId})>(
      (ref, key) async =>
          (await ref
                  .watch(payoutOrderRepositoryProvider)
                  .load(key.stokvelId, key.cycleId))
              .unwrap(),
    );
