import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AuthRestorePhase {
  signedOut,
  checking,
  restoring,
  restoreFailed,
  signedIn,
}

class AuthRestoreState {
  const AuthRestoreState({required this.phase, this.message});

  const AuthRestoreState.signedOut() : this(phase: AuthRestorePhase.signedOut);

  final AuthRestorePhase phase;
  final String? message;

  bool get isBusy =>
      phase == AuthRestorePhase.checking || phase == AuthRestorePhase.restoring;
}

final authRestoreStateProvider =
    NotifierProvider<AuthRestoreController, AuthRestoreState>(
      AuthRestoreController.new,
    );

class AuthRestoreController extends Notifier<AuthRestoreState> {
  @override
  AuthRestoreState build() =>
      const AuthRestoreState(phase: AuthRestorePhase.checking);

  void setPhase(AuthRestorePhase phase, {String? message}) {
    state = AuthRestoreState(phase: phase, message: message);
  }
}
