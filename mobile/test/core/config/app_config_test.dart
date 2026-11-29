import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/config/app_config.dart';

void main() {
  test('accepts matching native flavor and config', () {
    final config = AppConfig.fromValues(
      nativeFlavor: 'dev',
      environment: 'dev',
      rawUrl: 'https://dev.example.test',
    );
    expect(config.environment, 'dev');
    expect(config.apiBaseUrl.host, 'dev.example.test');
  });
  test('refuses missing values', () {
    expect(
      () => AppConfig.fromValues(
        nativeFlavor: 'dev',
        environment: '',
        rawUrl: '',
      ),
      throwsStateError,
    );
  });
  test('refuses a native flavor/config mismatch', () {
    expect(
      () => AppConfig.fromValues(
        nativeFlavor: 'prod',
        environment: 'dev',
        rawUrl: 'https://dev.example.test',
      ),
      throwsStateError,
    );
  });
  test('dev cleartext allows emulator and host-test loopback only', () {
    final config = AppConfig.fromValues(
      nativeFlavor: 'dev',
      environment: 'dev',
      rawUrl: 'http://10.0.2.2:8080',
    );
    expect(config.apiBaseUrl.host, '10.0.2.2');
    expect(
      AppConfig.fromValues(
        nativeFlavor: 'dev',
        environment: 'dev',
        rawUrl: 'http://localhost:8080',
      ).apiBaseUrl.host,
      'localhost',
    );
    expect(
      () => AppConfig.fromValues(
        nativeFlavor: 'dev',
        environment: 'dev',
        rawUrl: 'http://unapproved.example.test',
      ),
      throwsStateError,
    );
  });

  test('dev cleartext rejects unapproved network hosts', () {
    for (final host in ['unapproved.example.test', '192.168.1.88']) {
      expect(
        () => AppConfig.fromValues(
          nativeFlavor: 'dev',
          environment: 'dev',
          rawUrl: 'http://$host:8080',
        ),
        throwsStateError,
        reason: '$host is not an approved dev API host.',
      );
    }
  });

  test('staging also requires HTTPS', () {
    expect(
      () => AppConfig.fromValues(
        nativeFlavor: 'staging',
        environment: 'staging',
        rawUrl: 'http://staging.example.test',
      ),
      throwsStateError,
    );
  });

  test('production requires HTTPS', () {
    expect(
      () => AppConfig.fromValues(
        nativeFlavor: 'prod',
        environment: 'prod',
        rawUrl: 'http://api.example.test',
      ),
      throwsStateError,
    );
  });
}
