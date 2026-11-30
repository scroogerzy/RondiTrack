import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ronditrack_mobile/features/auth/auth_restore_state.dart';
import 'package:ronditrack_mobile/features/auth/auth_session.dart';

class SessionRestoreScreen extends ConsumerWidget {
  const SessionRestoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final restore = ref.watch(authRestoreStateProvider);
    final failed = restore.phase == AuthRestorePhase.restoreFailed;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.groups, size: 56),
                  const SizedBox(height: 20),
                  Text(
                    failed ? 'Session could not be restored' : 'Welcome back',
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  if (failed)
                    Text(
                      'Check your connection and try again. Your saved sign-in '
                      'has not been removed.',
                      textAlign: TextAlign.center,
                    )
                  else ...[
                    const Text(
                      'Restoring your secure session…',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    const CircularProgressIndicator(),
                  ],
                  if (failed) ...[
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: () =>
                          ref.read(authSessionProvider.notifier).retryRestore(),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () =>
                        ref.read(authSessionProvider.notifier).signOut(),
                    child: const Text('Sign out'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
