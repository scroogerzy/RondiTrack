import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ronditrack_mobile/core/auth/fake_auth.dart';
import 'package:ronditrack_mobile/core/data/app_data_mode.dart';
import 'package:ronditrack_mobile/features/auth/auth_session.dart';

class ProfileScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isApi = ref.watch(appDataModeProvider) == AppDataMode.api;
    final session = isApi ? ref.watch(authSessionProvider) : null;
    final fakeSession = ref.watch(fakeAuthProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const CircleAvatar(radius: 36, child: Icon(Icons.person, size: 36)),
          const SizedBox(height: 16),
          Text(
            session?.email.split('@').first ??
                fakeSession.email?.split('@').first ??
                'Account',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          Text(session?.email ?? fakeSession.email ?? 'Not signed in'),
          const SizedBox(height: 24),
          FilledButton.tonalIcon(
            onPressed: (session == null && !fakeSession.isSignedIn)
                ? null
                : () => signOutFromApp(ref),
            icon: const Icon(Icons.logout),
            label: const Text('Sign out'),
          ),
        ],
      ),
    );
  }
}
