// SPDX-FileCopyrightText: Copyright Tanuvintech
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/main/model/main_navigation_item.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/tvt/home/tvt_home_data.dart';
import 'package:thingsboard_app/tvt/home/tvt_home_page.dart';
import 'package:thingsboard_app/tvt/retry.dart';
import 'package:thingsboard_app/tvt/ui/tvt_nav_bar.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';

Widget app(Widget child, {Locale locale = const Locale('en', 'US')}) =>
    MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: Scaffold(body: child),
    );

AlarmInfo alarm(String type, AlarmSeverity severity) => AlarmInfo.fromJson({
  'id': {'entityType': 'ALARM', 'id': type},
  'createdTime': 1,
  'tenantId': {'entityType': 'TENANT', 'id': 't'},
  'type': type,
  'originator': {'entityType': 'DEVICE', 'id': 'd'},
  'originatorName': 'Pump',
  'severity': severity.name,
  'status': 'ACTIVE_UNACK',
  'acknowledged': false,
  'cleared': false,
  'startTs': 1,
  'endTs': 1,
  'ackTs': 0,
  'clearTs': 0,
  'propagate': false,
  'propagateToOwner': false,
  'propagateToTenant': false,
});

TvtAttention attention({
  int active = 0,
  int inactive = 0,
  Map<AlarmSeverity, SeverityAlarms> alarms = const {},
}) => TvtAttention(
  active: active,
  inactive: inactive,
  alarms: alarms,
  silentDevices: const [],
);

void main() {
  test('the most severe alarms come first', () {
    final data = attention(
      active: 3,
      inactive: 1,
      alarms: {
        AlarmSeverity.WARNING: (
          total: 7,
          newest: [alarm('w', AlarmSeverity.WARNING)],
        ),
        AlarmSeverity.CRITICAL: (
          total: 2,
          newest: [
            alarm('c1', AlarmSeverity.CRITICAL),
            alarm('c2', AlarmSeverity.CRITICAL),
          ],
        ),
      },
    );
    expect(data.firstAlarms(5).map((a) => a.type), ['c1', 'c2', 'w']);
    expect(data.firstAlarms(1).map((a) => a.type), ['c1']);
    expect(data.openAlarms, 9);
    expect(data.waiting, 10);
  });

  testWidgets('home: alarms, share of reporting devices, empty dashboards', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        TvtHomePage(
          loadAttention:
              () async => attention(
                active: 3,
                inactive: 1,
                alarms: {
                  AlarmSeverity.CRITICAL: (
                    total: 1,
                    newest: [alarm('Too hot', AlarmSeverity.CRITICAL)],
                  ),
                },
              ),
          loadDashboards: () async => [],
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('2 things need a look'), findsOneWidget);
    expect(find.text('3 of 4 devices are sending data'), findsOneWidget);
    expect(find.text('75%'), findsOneWidget);
    expect(find.text('Too hot'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('No dashboards found'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('home: an error can be tried again; Tamil', (tester) async {
    var calls = 0;
    await tester.pumpWidget(
      app(
        TvtHomePage(
          loadAttention: () async {
            if (calls++ < 2) throw Exception('offline');
            return attention();
          },
          loadDashboards: () async => [],
        ),
        locale: const Locale('ta', 'IN'),
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(OutlinedButton));
    await tester.pumpAndSettle();
    expect(calls, 3);
    expect(find.text('உங்கள் முதல் சாதனத்திற்குத் தயார்'), findsOneWidget);
  });

  testWidgets('menu bar: names for screen readers, taps, long Tamil name', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final handle = tester.ensureSemantics();
    var tapped = -1;
    await tester.pumpWidget(
      app(
        Align(
          alignment: Alignment.bottomCenter,
          child: TvtNavBar(
            currentIndex: 1,
            onTap: (i) => tapped = i,
            items: const [
              TbMainNavigationItem(title: 'Home', icon: Icons.home, path: '/a'),
              TbMainNavigationItem(
                title: 'அறிவிப்புகள் அனைத்தும்',
                icon: Icons.alarm,
                path: '/b',
              ),
              TbMainNavigationItem(title: 'More', icon: Icons.menu, path: '/c'),
              TbMainNavigationItem(title: 'X', icon: Icons.menu, path: '/d'),
            ],
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Home'), findsNothing);
    await tester.tap(find.bySemanticsLabel('More'));
    expect(tapped, 2);
    handle.dispose();
  });

  testWidgets('card: empty values are left out, a long name fits', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      app(
        TvtCard(
          onTap: () => taps++,
          child: TvtCardContent(
            title: 'Very long device name ' * 8,
            trailing: const TvtPill('Inactive', Colors.grey),
            opens: true,
            values: const [('Type', 'pump'), ('Label', ''), ('Phone', null)],
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('pump'), findsOneWidget);
    expect(find.text('Label'), findsNothing);
    expect(find.text('Phone'), findsNothing);
    await tester.tap(find.text('pump'));
    expect(taps, 1);
  });

  test('reading is tried once more, not more often', () async {
    var calls = 0;
    expect(
      await readWithRetry(() async {
        if (calls++ == 0) throw Exception('dropped');
        return 7;
      }, wait: Duration.zero),
      7,
    );
    calls = 0;
    await expectLater(
      readWithRetry(() async {
        calls++;
        throw Exception('offline');
      }, wait: Duration.zero),
      throwsException,
    );
    expect(calls, 2);
  });

  testWidgets('ring without devices shows 0%', (tester) async {
    await tester.pumpWidget(app(const TvtRing(part: 0, total: 0)));
    expect(find.text('0%'), findsOneWidget);
  });
}
