import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('feature transport and generated wire types stop in data layer', () {
    final featureRoot = Directory('lib/features');
    expect(featureRoot.existsSync(), isTrue);
    final violations = <String>[];
    for (final entity in featureRoot.listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final normalized = entity.path.replaceAll(r'\', '/');
      final isDataLayer = normalized.contains('/data/');
      final contents = entity.readAsStringSync();
      final hasTransportDependency =
          contents.contains('package:dio/dio.dart') ||
          contents.contains('core/network/rondi_api.dart') ||
          contents.contains('core/network/data/api_contract_models.dart') ||
          contents.contains('api_contract_models.g.dart') ||
          contents.contains('api_contract_models.freezed.dart');
      if (hasTransportDependency && !isDataLayer) {
        violations.add(normalized);
      }
    }
    expect(
      violations,
      isEmpty,
      reason: 'Transport/DTO dependency found outside data/: $violations',
    );
  });
}
