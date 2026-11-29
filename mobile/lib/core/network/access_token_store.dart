import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Access tokens are kept only in process memory. This class deliberately has
/// no disk, preferences, file or secure-storage adapter.
class AccessTokenStore {
  String? _token;
  void Function()? onCleared;

  String? get token => _token;

  set token(String? value) {
    _token = value;
  }

  void clear() {
    final hadToken = _token != null;
    _token = null;
    if (hadToken) onCleared?.call();
  }
}

final accessTokenStoreProvider = Provider<AccessTokenStore>(
  (ref) => AccessTokenStore(),
);
