import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/auth/fake_auth.dart';
import 'package:ronditrack_mobile/features/payouts/presentation/payout_order_controller.dart';

void main() {
  test('all seeded Ubuntu members see the Ubuntu payout order', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    const key = (stokvelId: 'ubuntu-savings-club', cycleId: 'ubuntu-cycle-5');

    for (final email in [
      'lerato@example.com',
      'sibusiso@example.com',
      'thabo@example.com',
    ]) {
      container.read(fakeAuthProvider.notifier).signIn(email);
      expect(await container.read(payoutOrderProvider(key).future), isNotNull);
    }
  });

  test('a non-member sees no payout order', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(fakeAuthProvider.notifier).signIn('sibusiso@example.com');
    const key = (
      stokvelId: 'mzanzi-monthly-stokvel',
      cycleId: 'mzanzi-cycle-5',
    );
    expect(await container.read(payoutOrderProvider(key).future), isNull);
  });
}
