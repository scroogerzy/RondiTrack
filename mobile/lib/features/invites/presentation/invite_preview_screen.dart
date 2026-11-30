import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/features/home/presentation/home_controller.dart';
import 'package:ronditrack_mobile/features/invites/data/invite_repository.dart';
import 'package:ronditrack_mobile/features/invites/domain/invite_preview.dart';

class InvitePreviewScreen extends ConsumerStatefulWidget {
  const InvitePreviewScreen({required this.code, super.key});

  final String code;

  @override
  ConsumerState<InvitePreviewScreen> createState() =>
      _InvitePreviewScreenState();
}

class _InvitePreviewScreenState extends ConsumerState<InvitePreviewScreen> {
  bool _joining = false;
  bool _joined = false;
  bool _alreadyMember = false;
  String? _joinError;

  String? _responseCode(Object error) {
    if (error is! DioException) return null;
    final body = error.response?.data;
    return body is Map ? body['code']?.toString() : null;
  }

  String _previewError(Object error) {
    final code = _responseCode(error);
    if (code == 'expired' ||
        (error is DioException && error.response?.statusCode == 410)) {
      return 'This invitation has expired.';
    }
    if (code == 'unknown' ||
        (error is DioException && error.response?.statusCode == 404)) {
      return 'This invitation is not valid.';
    }
    return mapFailure(error).message;
  }

  Future<void> _join() async {
    if (_joining || _joined || _alreadyMember) return;
    setState(() {
      _joining = true;
      _joinError = null;
    });

    try {
      await ref.read(inviteRepositoryProvider).join(widget.code);
      if (!mounted) return;
      ref.invalidate(homeControllerProvider);
      setState(() {
        _joining = false;
        _joined = true;
      });
    } on Object catch (error) {
      if (!mounted) return;
      final code = _responseCode(error);
      if (code == 'already-member') {
        ref.invalidate(homeControllerProvider);
        setState(() {
          _joining = false;
          _alreadyMember = true;
        });
        return;
      }
      if (code == 'expired' ||
          (error is DioException && error.response?.statusCode == 410)) {
        setState(() {
          _joining = false;
          _joinError = 'This invitation has expired.';
        });
        return;
      }
      setState(() {
        _joining = false;
        _joinError = mapFailure(error).message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final invite = ref.watch(invitePreviewProvider(widget.code));
    return Scaffold(
      appBar: AppBar(title: const Text('Stokvel invitation')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: invite.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => _InviteLoadFailure(
              message: _previewError(error),
              onRetry: () => ref.invalidate(invitePreviewProvider(widget.code)),
            ),
            data: _buildPreview,
          ),
        ),
      ),
    );
  }

  Widget _buildPreview(InvitePreview invite) => ListView(
    shrinkWrap: true,
    padding: const EdgeInsets.all(24),
    children: [
      const Icon(Icons.mail_outline, size: 56),
      const SizedBox(height: 16),
      Text(
        'You are invited to join a stokvel',
        style: Theme.of(context).textTheme.headlineSmall,
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 20),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                invite.stokvelName,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              _InviteDetail(
                label: 'Monthly contribution',
                value: invite.contributionAmountCents.formatEnZa(),
              ),
              _InviteDetail(label: 'Schedule', value: invite.schedule),
              _InviteDetail(label: 'Members', value: '${invite.memberCount}'),
              _InviteDetail(
                label: 'Rules',
                value: invite.rules.isEmpty ? 'Not specified' : invite.rules,
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),
      if (_joined)
        _JoinResult(
          message: 'You have joined ${invite.stokvelName}.',
          actionLabel: 'Go to RondiTrack',
          onPressed: () => context.go('/home'),
        )
      else if (_alreadyMember)
        _JoinResult(
          message: 'You are already a member of ${invite.stokvelName}.',
          actionLabel: 'Go to RondiTrack',
          onPressed: () => context.go('/home'),
        )
      else ...[
        if (_joinError != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Semantics(
              liveRegion: true,
              child: Text(
                _joinError!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          ),
        FilledButton.icon(
          key: const Key('join-invite'),
          onPressed: _joining ? null : _join,
          icon: const Icon(Icons.group_add_outlined),
          label: Text(_joining ? 'Joining...' : 'Join stokvel'),
        ),
      ],
    ],
  );
}

class _InviteLoadFailure extends StatelessWidget {
  const _InviteLoadFailure({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(24),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.mail_outline, size: 48),
        const SizedBox(height: 12),
        Text(message, textAlign: TextAlign.center),
        const SizedBox(height: 16),
        OutlinedButton(onPressed: onRetry, child: const Text('Retry')),
      ],
    ),
  );
}

class _InviteDetail extends StatelessWidget {
  const _InviteDetail({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelMedium),
        Text(value),
      ],
    ),
  );
}

class _JoinResult extends StatelessWidget {
  const _JoinResult({
    required this.message,
    required this.actionLabel,
    required this.onPressed,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Semantics(
        liveRegion: true,
        child: Text(message, textAlign: TextAlign.center),
      ),
      const SizedBox(height: 12),
      FilledButton(onPressed: onPressed, child: Text(actionLabel)),
    ],
  );
}
