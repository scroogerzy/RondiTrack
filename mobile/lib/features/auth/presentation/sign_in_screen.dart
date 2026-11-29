import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ronditrack_mobile/core/auth/fake_auth.dart';
import 'package:ronditrack_mobile/core/config/app_config.dart';
import 'package:ronditrack_mobile/core/data/app_data_mode.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/features/auth/auth_session.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const new({this.from, super.key});
  final String? from;

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _error;
  bool _loading = false;

  static const _seedPassword = String.fromEnvironment('DEV_SEED_PASSWORD');
  static const _seedPeople = <(String, String)>[
    ('Lerato Dlamini', 'lerato@example.com'),
    ('Sibusiso Ndlovu', 'sibusiso@example.com'),
    ('Thabo Mokoena', 'thabo@example.com'),
  ];

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signIn({String? passwordOverride}) async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final mode = ref.read(appDataModeProvider);
      if (mode == AppDataMode.fake) {
        final email = _email.text.trim().isEmpty
            ? 'lerato@example.com'
            : _email.text.trim();
        if (!ref.read(fakeAuthProvider.notifier).signIn(email)) {
          throw const FormatException(
            'Choose one of the seeded demo accounts.',
          );
        }
      } else {
        await ref
            .read(authSessionProvider.notifier)
            .signIn(_email.text.trim(), passwordOverride ?? _password.text);
      }
    } on Object catch (error) {
      final message = error is FormatException
          ? error.message
          : mapFailure(error).message;
      if (mounted) setState(() => _error = message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mode = ref.watch(appDataModeProvider);
    final config = mode == AppDataMode.api
        ? ref.watch(appConfigProvider)
        : null;
    final showDevPersonaPicker =
        mode == AppDataMode.api &&
        config?.isDevelopment == true &&
        _seedPassword.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Sign in to RondiTrack')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(24),
            children: [
              const Icon(Icons.groups, size: 56),
              const SizedBox(height: 16),
              Text(
                'Welcome back',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email address',
                  border: OutlineInputBorder(),
                ),
              ),
              if (mode == AppDataMode.api) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _password,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) async {
                    await _signIn();
                  },
                ),
              ],
              if (showDevPersonaPicker) ...[
                const SizedBox(height: 16),
                const Text('Development seed accounts'),
                for (final person in _seedPeople)
                  OutlinedButton(
                    onPressed: _loading
                        ? null
                        : () {
                            _email.text = person.$2;
                            _signIn(passwordOverride: _seedPassword);
                          },
                    child: Text('Sign in as ${person.$1}'),
                  ),
              ],
              if (widget.from != null)
                const Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: Text(
                    'You will return to your invitation after sign-in.',
                  ),
                ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _loading ? null : _signIn,
                child: Text(_loading ? 'Signing in...' : 'Sign in'),
              ),
              if (mode == AppDataMode.fake)
                const Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: Text('Local demo sign-in uses Lerato by default.'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
