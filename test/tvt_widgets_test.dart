// SPDX-FileCopyrightText: Copyright Tanuvintech
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/routes/v2/router_2.dart';
import 'package:thingsboard_app/tvt/dashboard_back.dart';
import 'package:thingsboard_app/utils/services/overlay_service/overlay_service.dart';
import 'package:toastification/toastification.dart';

void main() {
  testWidgets('an error message stays on screen, then goes away', (
    tester,
  ) async {
    await tester.pumpWidget(
      ToastificationWrapper(
        child: MaterialApp(
          navigatorKey: globalNavigatorKey,
          home: const Scaffold(),
        ),
      ),
    );
    OverlayService().showErrorNotification((_) => 'Wrong password');
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 700));
    expect(find.text('Wrong password'), findsOneWidget);

    // A second message replaces the first one.
    OverlayService().showErrorNotification((_) => 'No connection');
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('No connection'), findsOneWidget);
    expect(find.text('Wrong password'), findsNothing);

    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(find.text('No connection'), findsNothing);
  });

  testWidgets('the Back button goes to the dashboard, but not under a dialog', (
    tester,
  ) async {
    var pressed = 0;
    final key = GlobalKey<NavigatorState>();
    final router = GoRouter(
      navigatorKey: key,
      routes: [
        GoRoute(
          path: '/',
          builder:
              (_, _) => DashboardBackHandler(
                onBack: () async {
                  pressed++;
                  return true;
                },
                child: const Text('dashboard'),
              ),
        ),
      ],
    );
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(pressed, 1);
    expect(find.text('dashboard'), findsOneWidget);

    showDialog<void>(
      context: key.currentContext!,
      builder: (_) => const AlertDialog(title: Text('question')),
    );
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(pressed, 1);
    expect(find.text('question'), findsNothing);
  });
}
