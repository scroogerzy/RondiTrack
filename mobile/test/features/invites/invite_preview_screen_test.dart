import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ronditrack_mobile/features/invites/data/invite_repository.dart';
import 'package:ronditrack_mobile/features/invites/domain/invite_preview.dart';
import 'package:ronditrack_mobile/features/invites/presentation/invite_preview_screen.dart';

import '../../support/fake_invite_repository.dart';

void main() {
  testWidgets('loads and displays the API invite preview', (tester) async {
    final repository = FakeInviteRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [inviteRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(home: InvitePreviewScreen(code: 'INVITE-42')),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ubuntu Savings Club'), findsOneWidget);
    expect(find.text('Monthly contributions'), findsOneWidget);
    expect(find.text('R 150,00'), findsOneWidget);
    expect(find.text('2026-11-01 to 2026-11-30'), findsOneWidget);
    expect(repository.previewCalls, 1);
  });

  testWidgets('join is submitted once and success is shown', (tester) async {
    final gate = Completer<void>();
    final repository = FakeInviteRepository(onJoin: (_) => gate.future);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [inviteRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(home: InvitePreviewScreen(code: 'INVITE-42')),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('join-invite')));
    await tester.pump();
    expect(repository.joinCalls, 1);
    expect(find.text('Joining...'), findsOneWidget);

    await tester.tap(find.byKey(const Key('join-invite')));
    await tester.pump();
    expect(repository.joinCalls, 1);

    gate.complete();
    await tester.pumpAndSettle();
    expect(find.text('You have joined Ubuntu Savings Club.'), findsOneWidget);
    expect(find.text('Join stokvel'), findsNothing);
  });

  testWidgets('already-member conflict is treated as completed membership', (
    tester,
  ) async {
    final repository = FakeInviteRepository(
      onJoin: (_) async {
        final request = RequestOptions(path: '/api/v1/invites/INVITE-42/join');
        throw DioException(
          requestOptions: request,
          response: Response<Map<String, dynamic>>(
            requestOptions: request,
            statusCode: 409,
            data: {'code': 'already-member'},
          ),
        );
      },
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [inviteRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(home: InvitePreviewScreen(code: 'INVITE-42')),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('join-invite')));
    await tester.pumpAndSettle();

    expect(
      find.text('You are already a member of Ubuntu Savings Club.'),
      findsOneWidget,
    );
    expect(find.text('Join stokvel'), findsNothing);
    expect(repository.joinCalls, 1);
  });

  testWidgets('expired invitation displays a safe message and retry', (
    tester,
  ) async {
    final repository = _ExpiredInviteRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [inviteRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(home: InvitePreviewScreen(code: 'EXPIRED-42')),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('This invitation has expired.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
}

class _ExpiredInviteRepository extends FakeInviteRepository {
  @override
  Future<InvitePreview> preview(String code) async {
    final request = RequestOptions(path: '/api/v1/invites/$code');
    throw DioException(
      requestOptions: request,
      response: Response<Map<String, dynamic>>(
        requestOptions: request,
        statusCode: 410,
        data: {'code': 'expired'},
      ),
    );
  }
}
