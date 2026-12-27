// SPDX-FileCopyrightText: Copyright Tanuvintech
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:thingsboard_app/config/routes/v2/routes_config/routes/main_routes.dart';
import 'package:thingsboard_app/constants/app_constants.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/tvt/licenses.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/tvt/web_permissions.dart';
import 'package:thingsboard_app/utils/services/endpoint/endpoint_service.dart';
import 'package:thingsboard_app/utils/utils.dart';

Map<String, dynamic> arb(String name) =>
    jsonDecode(File('lib/l10n/intl_$name.arb').readAsStringSync())
        as Map<String, dynamic>;

void main() {
  test('pages that open a dashboard share its navigator', () {
    // A page in the outer navigator cannot open a page of the inner one: it stays empty.
    void check(List<RouteBase> routes) {
      for (final route in routes) {
        if (route is GoRoute) {
          expect(route.parentNavigatorKey, isNull, reason: route.path);
        }
        check(route.routes);
      }
    }

    check(allMainPages);
  });

  test('a missing or restarting server does not count as a refused sign-in', () {
    bool away(ThingsboardError e) => Utils.isServerUnavailable(e);
    const general = ThingsBoardErrorCode.general;
    expect(away(ThingsboardError(message: 'Unable to connect', errorCode: general)), isTrue);
    expect(away(ThingsboardError(message: '502: Bad Gateway', errorCode: general, status: 502)), isTrue);
    expect(away(ThingsboardError(message: 'closed', errorCode: general, error: 'x')), isTrue);
    expect(away(ThingsboardError(message: 'Session expired!', errorCode: ThingsBoardErrorCode.jwtTokenExpired)), isFalse);
    expect(away(ThingsboardError(message: 'no', errorCode: ThingsBoardErrorCode.authentication, status: 401, error: 'x')), isFalse);
  });

  test('only the exact server origin is trusted', () {
    final server = Uri.parse('https://iot.example.com');
    bool ok(String url) => isSameOrigin(Uri.parse(url), server);
    expect(ok('https://iot.example.com/dashboard/1?a=b'), isTrue);
    expect(ok('https://IOT.example.com:443/'), isTrue);
    expect(ok('https://iot.example.com.evil.com/'), isFalse);
    expect(ok('http://iot.example.com/'), isFalse);
    expect(ok('https://iot.example.com:8443/'), isFalse);
    expect(ok('https://iot.example.com@evil.com/'), isFalse);
  });

  test('the server address comes from the build only', () async {
    final service = EndpointService();
    expect(
      await service.getEndpoint(),
      ThingsboardAppConstants.thingsBoardApiEndpoint,
    );
    expect(await service.isCustomEndpoint(), isFalse);
  });

  test('every text exists in English and Tamil', () {
    Set<String> keys(Map<String, dynamic> m) =>
        m.keys.where((k) => !k.startsWith('@')).toSet();
    expect(keys(arb('ta_IN')), keys(arb('en_US')));
  });

  test('Tamil and English load; plurals and values work', () async {
    var s = await S.load(const Locale('ta', 'IN'));
    expect(s.devices(1), 'சாதனம்');
    expect(s.devices(2), 'சாதனங்கள்');
    expect(s.appVersion('1.0'), 'பதிப்பு 1.0');
    s = await S.load(const Locale('en', 'US'));
    expect(s.devices(2), 'Devices');
    expect(Intl.defaultLocale, 'en_US');
  });

  test('no upstream brand in texts, images and Android resources', () {
    final files = [
      ...Directory('lib/l10n').listSync(),
      ...Directory('assets').listSync(recursive: true),
      ...Directory('android/app/src').listSync(recursive: true),
    ].whereType<File>().where((f) => !f.path.endsWith('.png'));
    for (final f in files) {
      expect(
        f.readAsStringSync().toLowerCase().contains('thingsboard'),
        isFalse,
        reason: f.path,
      );
      expect(f.path.toLowerCase().contains('thingsboard'), isFalse);
    }
  });

  test('the manifest asks only for the permissions the app uses', () {
    final manifest =
        File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
    final found = RegExp(
      r'uses-permission[^>]*android\.permission\.(\w+)',
    ).allMatches(manifest).map((m) => m[1]).toSet();
    expect(found, {
      'INTERNET',
      'ACCESS_COARSE_LOCATION',
      'ACCESS_FINE_LOCATION',
      'CAMERA',
      'POST_NOTIFICATIONS',
    });
  });

  testWidgets('the licence page carries the licence of the base app', (
    tester,
  ) async {
    registerTvtLicenses();
    await tester.runAsync(() async {
      final text = await DefaultAssetBundle.of(
        tester.binding.rootElement!,
      ).loadString('LICENSE-flutter_thingsboard_app.txt');
      expect(text, contains('Copyright 2021 The ThingsBoard Authors'));
      expect(text, contains('Redistributions in binary form'));
    });
  });
}
