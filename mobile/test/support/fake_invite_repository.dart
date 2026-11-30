import 'package:ronditrack_mobile/core/money/cents.dart';
import 'package:ronditrack_mobile/features/invites/data/invite_repository.dart';
import 'package:ronditrack_mobile/features/invites/domain/invite_preview.dart';

class FakeInviteRepository implements InviteRepository {
  FakeInviteRepository({this.onJoin});

  final Future<void> Function(String code)? onJoin;
  int previewCalls = 0;
  int joinCalls = 0;

  static const previewValue = InvitePreview(
    stokvelId: 'ubuntu-savings-club',
    stokvelName: 'Ubuntu Savings Club',
    rules: 'Monthly contributions',
    contributionAmountCents: Cents(15000),
    schedule: '2026-11-01 to 2026-11-30',
    memberCount: 8,
  );

  @override
  Future<InvitePreview> preview(String code) async {
    previewCalls++;
    return previewValue;
  }

  @override
  Future<void> join(String code) async {
    joinCalls++;
    await onJoin?.call(code);
  }
}
