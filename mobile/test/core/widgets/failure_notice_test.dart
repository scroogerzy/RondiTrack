import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/core/widgets/failure_notice.dart';

void main() {
  testWidgets('server failure shows a copyable reference until dismissed', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FailureNotice(error: ServerFailure(correlationId: 'trace-123')),
        ),
      ),
    );

    expect(
      find.text('Sorry, something went wrong. Reference: trace-123'),
      findsOneWidget,
    );
    expect(find.text('Copy reference'), findsOneWidget);
    await tester.tap(find.byTooltip('Dismiss message'));
    await tester.pump();
    expect(find.text('Copy reference'), findsNothing);
  });

  testWidgets('offline failure offers a manual retry', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FailureNotice(
            error: const NoAnswerFailure(),
            onRetry: () => retries++,
          ),
        ),
      ),
    );

    expect(
      find.text("You're offline, or we couldn't reach the server."),
      findsOneWidget,
    );
    await tester.tap(find.text('Try again'));
    expect(retries, 1);
  });

  testWidgets('429 shows the exact server-provided wait', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: FailureNotice(error: RateLimitedFailure(27))),
      ),
    );
    expect(
      find.text('Please wait 27 seconds before trying again.'),
      findsOneWidget,
    );
  });

  testWidgets('403 shows the permission detail without signing out', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FailureNotice(
            error: ForbiddenFailure('Treasurer role required.'),
          ),
        ),
      ),
    );
    expect(find.text('Treasurer role required.'), findsOneWidget);
  });
}
