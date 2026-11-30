import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';
import 'package:ronditrack_mobile/features/auth/presentation/register_screen.dart';

class _FakeRondiApi extends RondiApi {
  _FakeRondiApi({this.failure}) : super(Dio());

  Object? failure;
  String? fullName;
  String? email;
  String? password;
  int calls = 0;

  @override
  Future<Map<String, dynamic>> register(
    String fullName,
    String email,
    String password,
  ) async {
    calls++;
    this.fullName = fullName;
    this.email = email;
    this.password = password;
    if (failure != null) throw failure!;
    return {'id': 'new-user-id', 'fullName': fullName, 'email': email};
  }
}

class _RegistrationHost extends StatefulWidget {
  const _RegistrationHost({required this.openRegistration});

  final Future<String?> Function() openRegistration;

  @override
  State<_RegistrationHost> createState() => _RegistrationHostState();
}

class _RegistrationHostState extends State<_RegistrationHost> {
  String? registeredEmail;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(registeredEmail ?? 'Not registered'),
          FilledButton(
            onPressed: () async {
              final email = await widget.openRegistration();
              if (mounted && email != null) {
                setState(() => registeredEmail = email);
              }
            },
            child: const Text('Open registration'),
          ),
        ],
      ),
    ),
  );
}

GoRouter _router() {
  late final GoRouter router;
  router = GoRouter(
    initialLocation: '/sign-in',
    routes: [
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => _RegistrationHost(
          openRegistration: () =>
              router.push<String>('/register?from=%2Fjoin%2FINVITE-42'),
        ),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) =>
            RegisterScreen(from: state.uri.queryParameters['from']),
      ),
    ],
  );
  return router;
}

Future<void> _openRegistration(WidgetTester tester) async {
  await tester.tap(find.text('Open registration'));
  await tester.pumpAndSettle();
  expect(find.byType(RegisterScreen), findsOneWidget);
}

Future<void> _enterFieldText(
  WidgetTester tester,
  String key,
  String value,
) async {
  final field = find.byKey(Key(key));
  await tester.scrollUntilVisible(
    field,
    240,
    scrollable: find
        .descendant(
          of: find.byType(RegisterScreen),
          matching: find.byType(Scrollable),
        )
        .first,
  );
  await tester.enterText(field, value);
}

Future<void> _enterValidDetails(WidgetTester tester) async {
  await _enterFieldText(tester, 'register-full-name', 'Example Member');
  await _enterFieldText(tester, 'register-email', 'new@example.com');
  await _enterFieldText(tester, 'register-password', 'StrongPassword123');
  await _enterFieldText(
    tester,
    'register-confirm-password',
    'StrongPassword123',
  );
}

Future<void> _submitRegistration(WidgetTester tester) async {
  final button = find.widgetWithText(FilledButton, 'Create account');
  await tester.scrollUntilVisible(
    button,
    240,
    scrollable: find
        .descendant(
          of: find.byType(RegisterScreen),
          matching: find.byType(Scrollable),
        )
        .first,
  );
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('registration validates required fields locally', (tester) async {
    final api = _FakeRondiApi();
    final router = _router();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [rondiApiProvider.overrideWithValue(api)],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await _openRegistration(tester);
    await _submitRegistration(tester);

    expect(find.text('Enter your full name.'), findsOneWidget);
    expect(find.text('Enter your email address.'), findsOneWidget);
    expect(find.text('Enter a password.'), findsOneWidget);
    expect(find.text('Confirm your password.'), findsOneWidget);
    expect(api.calls, 0);
    router.dispose();
  });

  testWidgets('registration validates email password length and confirmation', (
    tester,
  ) async {
    final api = _FakeRondiApi();
    final router = _router();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [rondiApiProvider.overrideWithValue(api)],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await _openRegistration(tester);
    await tester.enterText(
      find.byKey(const Key('register-full-name')),
      'Example Member',
    );
    await tester.enterText(find.byKey(const Key('register-email')), 'invalid');
    await tester.enterText(find.byKey(const Key('register-password')), 'short');
    await tester.enterText(
      find.byKey(const Key('register-confirm-password')),
      'different',
    );
    await _submitRegistration(tester);

    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(
      find.text('Password must be at least 12 characters.'),
      findsOneWidget,
    );
    expect(find.text('Passwords do not match.'), findsOneWidget);
    expect(api.calls, 0);
    router.dispose();
  });

  testWidgets('registration shows server validation beside the field', (
    tester,
  ) async {
    final api = _FakeRondiApi(
      failure: const ValidationFailure({
        'Email': ['An account with this email already exists.'],
      }),
    );
    final router = _router();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [rondiApiProvider.overrideWithValue(api)],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await _openRegistration(tester);
    await _enterValidDetails(tester);
    await _submitRegistration(tester);

    expect(
      find.text('An account with this email already exists.'),
      findsOneWidget,
    );
    expect(api.calls, 1);
    router.dispose();
  });

  testWidgets('successful registration returns to sign in without signing in', (
    tester,
  ) async {
    final api = _FakeRondiApi();
    final router = _router();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [rondiApiProvider.overrideWithValue(api)],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await _openRegistration(tester);
    expect(
      find.text('Your invitation will still be waiting after sign-in.'),
      findsOneWidget,
    );
    await _enterValidDetails(tester);
    await _submitRegistration(tester);

    expect(find.text('new@example.com'), findsOneWidget);
    expect(api.calls, 1);
    expect(api.fullName, 'Example Member');
    expect(api.email, 'new@example.com');
    expect(api.password, 'StrongPassword123');
    router.dispose();
  });

  testWidgets('duplicate account error is shown without clearing the form', (
    tester,
  ) async {
    final api = _FakeRondiApi(
      failure: const ConflictFailure(
        'An account with this email already exists.',
      ),
    );
    final router = _router();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [rondiApiProvider.overrideWithValue(api)],
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await _openRegistration(tester);
    await _enterValidDetails(tester);
    await _submitRegistration(tester);

    expect(
      find.text('An account with this email already exists.'),
      findsOneWidget,
    );
    expect(
      tester
          .widget<TextFormField>(find.byKey(const Key('register-email')))
          .controller!
          .text,
      'new@example.com',
    );
    expect(api.calls, 1);
    router.dispose();
  });
}
