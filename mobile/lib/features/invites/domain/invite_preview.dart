import 'package:ronditrack_mobile/core/money/cents.dart';

class InvitePreview {
  const InvitePreview({
    required this.stokvelId,
    required this.stokvelName,
    required this.rules,
    required this.contributionAmountCents,
    required this.schedule,
    required this.memberCount,
  });

  factory InvitePreview.fromJson(Map<String, dynamic> json) {
    final amountValue = json['contributionAmount'];
    final amount = amountValue is num
        ? amountValue
        : num.tryParse(amountValue?.toString() ?? '');
    final countValue = json['memberCount'];
    final count = countValue is int
        ? countValue
        : int.tryParse(countValue?.toString() ?? '');
    final stokvelId = json['stokvelId']?.toString();
    final stokvelName = json['stokvelName']?.toString();
    final schedule = json['schedule']?.toString();

    if (amount == null ||
        count == null ||
        stokvelId == null ||
        stokvelId.isEmpty ||
        stokvelName == null ||
        stokvelName.isEmpty ||
        schedule == null ||
        schedule.isEmpty) {
      throw const FormatException('The invite preview response is incomplete.');
    }

    return InvitePreview(
      stokvelId: stokvelId,
      stokvelName: stokvelName,
      rules: json['rules']?.toString() ?? '',
      contributionAmountCents: Cents((amount * 100).round()),
      schedule: schedule,
      memberCount: count,
    );
  }

  final String stokvelId;
  final String stokvelName;
  final String rules;
  final Cents contributionAmountCents;
  final String schedule;
  final int memberCount;
}
