// This screen keeps related widget configuration together for readability.
// ignore_for_file: lines_longer_than_80_chars
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ronditrack_mobile/core/network/app_result.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/core/theme/rondi_status_colors.dart';
import 'package:ronditrack_mobile/core/widgets/failure_notice.dart';
import 'package:ronditrack_mobile/features/home/presentation/home_controller.dart';
import 'package:ronditrack_mobile/features/payouts/data/payout_order_repository_provider.dart';
import 'package:ronditrack_mobile/features/payouts/domain/payout_order.dart';
import 'package:ronditrack_mobile/features/payouts/presentation/payout_order_controller.dart';

class PayoutOrderScreen extends ConsumerStatefulWidget {
  const new({required this.stokvelId, required this.cycleId, super.key});
  final String stokvelId;
  final String cycleId;

  @override
  ConsumerState<PayoutOrderScreen> createState() => _PayoutOrderScreenState();
}

class _PayoutOrderScreenState extends ConsumerState<PayoutOrderScreen> {
  Failure? _writeFailure;

  @override
  Widget build(BuildContext context) {
    final stokvelId = widget.stokvelId;
    final cycleId = widget.cycleId;
    final key = (stokvelId: stokvelId, cycleId: cycleId);
    final order = ref.watch(payoutOrderProvider(key));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payout rotation'),
        leading: BackButton(onPressed: () => context.pop()),
      ),
      body: order.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => FailureNotice(
          error: error,
          onRetry: () => ref.invalidate(payoutOrderProvider(key)),
        ),
        data: (value) {
          if (value == null) {
            return const Center(child: Text('Not found'));
          }
          if (value.entries.isEmpty) {
            return const Center(
              child: Text('No members are in this payout rotation yet.'),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Cycle ${value.cycleNumber}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              const Text(
                'The order below is supplied by RondiTrack. It is not recalculated on this device.',
              ),
              const SizedBox(height: 12),
              if (_writeFailure != null) FailureNotice(error: _writeFailure!),
              FilledButton.icon(
                onPressed: () async {
                  setState(() => _writeFailure = null);
                  try {
                    (await ref
                            .read(payoutOrderRepositoryProvider)
                            .recordPayout(stokvelId, cycleId))
                        .unwrap();
                    ref
                      ..invalidate(payoutOrderProvider(key))
                      ..invalidate(stokvelDetailProvider(stokvelId))
                      ..invalidate(homeControllerProvider);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Payout recorded successfully.'),
                        ),
                      );
                    }
                  } on Object catch (error) {
                    if (context.mounted) {
                      setState(() => _writeFailure = mapFailure(error));
                    }
                  }
                },
                icon: const Icon(Icons.payments_outlined),
                label: const Text('Record payout'),
              ),
              const SizedBox(height: 12),
              for (final entry in value.entries) _PayoutEntryTile(entry: entry),
            ],
          );
        },
      ),
    );
  }
}

class _PayoutEntryTile extends StatelessWidget {
  const new({required this.entry});
  final PayoutOrderEntry entry;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<RondiStatusColors>() ??
        RondiStatusColors.light;
    final pair = switch (entry.status) {
      PayoutStatus.next => (colors.paidOutBackground, colors.paidOutForeground),
      PayoutStatus.paid => (
        colors.contributionPaidBackground,
        colors.contributionPaidForeground,
      ),
      PayoutStatus.upcoming => (
        colors.closedBackground,
        colors.closedForeground,
      ),
      PayoutStatus.unknown => (
        Theme.of(context).colorScheme.surfaceContainerHighest,
        Theme.of(context).colorScheme.onSurface,
      ),
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(child: Text('${entry.position}')),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    entry.memberName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  entry.amount.formatEnZa(),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Chip(
                  label: Text(entry.status.label),
                  backgroundColor: pair.$1,
                  labelStyle: TextStyle(color: pair.$2),
                  visualDensity: VisualDensity.compact,
                ),
                Text(entry.payoutDateUtc.toLocal().toString().split(' ').first),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
