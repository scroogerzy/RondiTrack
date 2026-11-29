import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppConfig {
  const new(this.environment, this.apiBaseUrl);

  factory load({required String nativeFlavor}) {
    const environment = String.fromEnvironment('APP_ENV');
    const rawUrl = String.fromEnvironment('API_BASE_URL');
    return AppConfig.fromValues(
      nativeFlavor: nativeFlavor,
      environment: environment,
      rawUrl: rawUrl,
    );
  }

  factory fromValues({
    required String nativeFlavor,
    required String environment,
    required String rawUrl,
  }) {
    if (environment.isEmpty || rawUrl.isEmpty) {
      throw StateError(
        'Missing APP_ENV or API_BASE_URL; pass --dart-define-from-file.',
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

    if (environment == 'dev') {
      if (uri.scheme == 'http' && !devCleartextHosts.contains(uri.host)) {
        throw StateError(
          'Plain HTTP is allowed only for the configured dev hosts.',
        );
      }
    } else if (uri.scheme != 'https') {
      throw StateError('Staging and production require HTTPS.');
    }

    if (!{'dev', 'staging', 'prod'}.contains(environment)) {
      throw StateError('Unknown app environment: $environment.');
    }
    return AppConfig(environment, uri);
  }

  /// Client-side dev allow-list includes the Android emulator host and loopback
  /// for host-run live tests. Android itself is further restricted by the dev
  /// network-security XML to the single emulator host used by dev.json.
  static const Set<String> devCleartextHosts = {
    '10.0.2.2',
    'localhost',
    '127.0.0.1',
  };

  final String environment;
  final Uri apiBaseUrl;
  bool get isDevelopment => environment == 'dev';
}

final appConfigProvider = Provider<AppConfig>(
  (ref) => throw StateError('AppConfig must be supplied by main().'),
);
