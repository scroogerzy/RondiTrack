import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppConfig {
  const new(this.environment, this.apiBaseUrl, {this.refreshCookieName = ''});

  factory load({required String nativeFlavor}) {
    const environment = String.fromEnvironment('APP_ENV');
    const rawUrl = String.fromEnvironment('API_BASE_URL');
    const refreshCookieName = String.fromEnvironment('REFRESH_COOKIE_NAME');
    return AppConfig.fromValues(
      nativeFlavor: nativeFlavor,
      environment: environment,
      rawUrl: rawUrl,
      refreshCookieName: refreshCookieName,
    );
  }

  factory fromValues({
    required String nativeFlavor,
    required String environment,
    required String rawUrl,
    required String refreshCookieName,
  }) {
    if (environment.isEmpty ||
        rawUrl.isEmpty ||
        refreshCookieName.trim().isEmpty) {
      throw StateError(
        'Missing APP_ENV, API_BASE_URL or REFRESH_COOKIE_NAME; '
        'pass --dart-define-from-file.',
      );
    }
    if (nativeFlavor.isEmpty || environment != nativeFlavor) {
      throw StateError(
        'Native flavor/config mismatch: $nativeFlavor vs $environment.',
      );
    }
    final uri = Uri.tryParse(rawUrl);
    if (uri == null ||
        !uri.hasScheme ||
        uri.host.isEmpty ||
        !{'http', 'https'}.contains(uri.scheme)) {
      throw const FormatException('Invalid API URL.');
    }
    if (environment == 'prod' && uri.scheme != 'https') {
      throw StateError('Production requires HTTPS.');
    }
    return AppConfig(
      environment,
      uri,
      refreshCookieName: refreshCookieName.trim(),
    );
  }

  final String environment;
  final Uri apiBaseUrl;
  final String refreshCookieName;

  bool get isDevelopment => environment == 'dev';
}

final appConfigProvider = Provider<AppConfig>(
  (ref) => throw StateError('AppConfig must be supplied by main().'),
);
