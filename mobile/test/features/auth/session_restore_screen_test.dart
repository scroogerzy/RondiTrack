import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/features/auth/auth_restore_state.dart';
import 'package:ronditrack_mobile/features/auth/auth_session.dart';
import 'package:ronditrack_mobile/features/auth/presentation/session_restore_screen.dart';

class _RestoreFailedController extends AuthRestoreController {
  @override
  AuthRestoreState build() => const AuthRestoreState(
    phase: AuthRestorePhase.restoreFailed,
    message: 'offline',
  );
}

class _AuthController extends AuthSessionController {
  int retryCalls = 0;
  int signOutCalls = 0;

  @override
  AuthSession? build() => null;

  @override
  Future<void> retryRestore() async {
    retryCalls++;
  }

  @override
  Future<void> signOut() async {
    signOutCalls++;
  }
}

void main() {
  testWidgets('restore failure offers retry and sign out', (tester) async {
    late _AuthController authController;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRestoreStateProvider.overrideWith(_RestoreFailedController.new),
          authSessionProvider.overrideWith(() {
            authController = _AuthController();
            return authController;
          }),
        ],
        child: const MaterialApp(home: SessionRestoreScreen()),
      ),
    );

    expect(find.text('Session could not be restored'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(find.text('Sign out'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();
    expect(authController.retryCalls, 1);

    await tester.tap(find.text('Sign out'));
    await tester.pump();
    expect(authController.signOutCalls, 1);
  });

  testWidgets('restore in progress shows progress and sign out', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRestoreStateProvider.overrideWith(() => _BusyRestoreController()),
          authSessionProvider.overrideWith(_AuthController.new),
        ],
        child: const MaterialApp(home: SessionRestoreScreen()),
      ),
    );

    expect(find.text('Restoring your secure session…'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Sign out'), findsOneWidget);
  });
}

class _BusyRestoreController extends AuthRestoreController {
  @override
  AuthRestoreState build() =>
      const AuthRestoreState(phase: AuthRestorePhase.restoring);
}
