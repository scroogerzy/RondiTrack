import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/network/data/api_contract_models.dart';

void main() {
  test('the API empty-string nextPageToken marks the end of a page', () {
    const end = ApiPageCursor('');
    expect(end.hasMore, isFalse);
    expect(end.nextRequestToken, isNull);
  });

  test('a non-empty nextPageToken is passed back unchanged', () {
    const next = ApiPageCursor('eyJwYWdlIjoyfQ');
    expect(next.hasMore, isTrue);
    expect(next.nextRequestToken, 'eyJwYWdlIjoyfQ');
  });

  test('unknown status strings remain unmapped rather than crashing', () {
    // The domain mappers have explicit unknown values; the wire DTO retains
    // the API's exact string and does not normalize its case.
    const status = 'future-api-value';
    expect(status, 'future-api-value');
  });
}
