import 'package:ronditrack_mobile/core/money/cents.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/features/payouts/domain/payout_order.dart';
import 'package:ronditrack_mobile/features/payouts/domain/payout_order_repository.dart';

/// Mirrors the API seed memberships: all three personas are Ubuntu members;
/// only Lerato is a member of Mzanzi.
class FakePayoutOrderRepository implements PayoutOrderRepository {
  const new(this.email);
  final String? email;

  bool _isMember(String stokvelId) {
    if (email == null) return false;
    if (stokvelId == 'ubuntu-savings-club') {
      return const {
        'lerato@example.com',
        'sibusiso@example.com',
        'thabo@example.com',
      }.contains(email);
    }
    return stokvelId == 'mzanzi-monthly-stokvel' &&
        email == 'lerato@example.com';
  }

  @override
  Future<AppResult<PayoutOrder?>> load(String stokvelId, String cycleId) async {
    if (!_isMember(stokvelId)) return const Success(null);
    if (!{
      'ubuntu-savings-club:ubuntu-cycle-5',
      'mzanzi-monthly-stokvel:mzanzi-cycle-5',
    }.contains('$stokvelId:$cycleId')) {
      return const Success(null);
    }

    final ubuntu = stokvelId == 'ubuntu-savings-club';
    final date = DateTime.utc(2026, 11, 30, 22);
    return Success(
      PayoutOrder(
        stokvelId: stokvelId,
        cycleId: cycleId,
        cycleNumber: 5,
        entries: [
          PayoutOrderEntry(
            memberId: 'lerato@example.com',
            memberName: 'Lerato Dlamini',
            position: 1,
            amount: Cents(ubuntu ? 150000 : 100000),
            payoutDateUtc: date,
            status: PayoutStatus.upcoming,
          ),
          PayoutOrderEntry(
            memberId: 'sibusiso@example.com',
            memberName: 'Sibusiso Ndlovu',
            position: 2,
            amount: Cents(ubuntu ? 150000 : 100000),
            payoutDateUtc: date,
            status: PayoutStatus.next,
          ),
          PayoutOrderEntry(
            memberId: 'thabo@example.com',
            memberName: 'Thabo Mokoena',
            position: 3,
            amount: Cents(ubuntu ? 150000 : 100000),
            payoutDateUtc: date,
            status: PayoutStatus.upcoming,
          ),
        ],
      ),
    );
  }

  @override
  Future<AppResult<void>> recordPayout(String stokvelId, String cycleId) async {
    if (!_isMember(stokvelId)) return const Success(null);
    if (email != 'lerato@example.com') {
      return const Failed(
        ForbiddenFailure('Only a treasurer can record a payout.'),
      );
    }
    return const Failed(RuleFailure('Payout recording requires the live API.'));
  }
}
