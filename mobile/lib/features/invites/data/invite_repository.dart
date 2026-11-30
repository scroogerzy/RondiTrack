import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/invites/domain/invite_preview.dart';

abstract interface class InviteRepository {
  Future<InvitePreview> preview(String code);
  Future<void> join(String code);
}

class ApiInviteRepository implements InviteRepository {
  const new(this.api);

  final RondiApi api;

  @override
  Future<InvitePreview> preview(String code) async =>
      InvitePreview.fromJson(await api.invitePreview(code));

  @override
  Future<void> join(String code) async {
    final response = await api.joinInvite(code);
    if (response['joined'] != true) {
      throw const FormatException('The server did not confirm the invitation.');
    }
  }
}

final inviteRepositoryProvider = Provider<InviteRepository>(
  (ref) => ApiInviteRepository(ref.watch(rondiApiProvider)),
);

final FutureProviderFamily<InvitePreview, String> invitePreviewProvider =
    FutureProvider.family<InvitePreview, String>(
      (ref, code) => ref.watch(inviteRepositoryProvider).preview(code),
    );
