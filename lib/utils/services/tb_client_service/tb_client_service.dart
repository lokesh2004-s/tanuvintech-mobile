// Modified by Tanuvintech: without a connection the session is kept and the user can retry.
import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/routes/v2/router_2.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/utils/services/communication/events/user_loaded_event.dart';
import 'package:thingsboard_app/utils/services/communication/i_communication_service.dart';
import 'package:thingsboard_app/utils/services/endpoint/i_endpoint_service.dart';
import 'package:thingsboard_app/utils/services/loading_service/i_loading_service.dart';
import 'package:thingsboard_app/utils/services/overlay_service/i_overlay_service.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/utils.dart';
import 'package:thingsboard_client/thingsboard_client.dart';

class TbClientService implements ITbClientService {
  late ThingsboardClient _client;
  @override
  ThingsboardClient get client => _client;
  final IOverlayService _overlayService = getIt();
  final TbStorage _storage = getIt();
  Future<void>? _connecting;
  bool _connectionMessageOpen = false;

  /// The tokens of the last signed-in session.
  ({String jwt, String? refresh})? _session;
  @override
  Future<void> init() async {
    final endpoint = await getIt<IEndpointService>().getEndpoint();
    log('TbClient::init() endpoint: $endpoint');

    _client = ThingsboardClient(
      endpoint,
      storage: getIt(),
      onUserLoaded: () {
        onUserLoaded();
      },
      onError: (e) {
        onClientError(e);
      },
      onLoadStarted: () {
        onLoadStarted();
      },
      onLoadFinished: () {
        onLoadFinished();
      },
      computeFunc: <Q, R>(callback, message) => compute(callback, message),
    );

    // The app starts at the latest after three seconds; a slow connection
    // continues behind the first page.
    await Future.any([connect(), Future.delayed(const Duration(seconds: 3))]);
  }

  @override
  Future<void> connect() =>
      _connecting ??= _connect().whenComplete(() => _connecting = null);

  Future<void> _connect() async {
    final jwt = await _storage.getItem('jwt_token') as String?;
    final refresh = await _storage.getItem('refresh_token') as String?;
    while (true) {
      try {
        await _client.init();
        return;
      } catch (e) {
        log('Failed to init tbClient: $e');
        if (!Utils.isServerUnavailable(e)) {
          _session = null;
          await _client.logout(requestConfig: RequestConfig(ignoreErrors: true));
          if (!_isSignInError(e)) {
            await _waitForApp();
            onInitError(e);
          }
          return;
        }
        // The client library deletes the tokens when a refresh fails, also if
        // the reason is only a missing connection.
        if (jwt != null) {
          await _storage.setItem('jwt_token', jwt);
        }
        if (refresh != null) {
          await _storage.setItem('refresh_token', refresh);
        }
        await _waitForApp();
        await _showConnectionMessage(retry: true);
      }
    }
  }

  @override
  void forgetSession() => _session = null;

  bool _isSignInError(dynamic e) =>
      e is ThingsboardError &&
      const [
        ThingsBoardErrorCode.authentication,
        ThingsBoardErrorCode.jwtTokenExpired,
        ThingsBoardErrorCode.credentialsExpired,
      ].contains(e.errorCode);

  /// Messages need the navigator, which does not exist while the app starts.
  Future<void> _waitForApp() async {
    while (globalNavigatorKey.currentContext == null) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  }

  Future<void> _showConnectionMessage({bool retry = false}) async {
    // One message is enough when several requests fail together.
    while (_connectionMessageOpen) {
      if (!retry) {
        return;
      }
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    _connectionMessageOpen = true;
    try {
      await _overlayService.showAlertDialog(
        content:
            (context) => DialogContent(
              title: S.of(context).connectionError,
              message: S.of(context).failedToConnectToServer,
              ok: retry ? S.of(context).retry : 'OK',
            ),
      );
    } finally {
      _connectionMessageOpen = false;
    }
  }

  Future<void> onUserLoaded() async {
    log('onUser loaded: ${_client.getAuthUser()?.userId}');
    final session = _session;
    _session = null;
    if (_client.isAuthenticated()) {
      final jwt = _client.getJwtToken();
      if (jwt != null &&
          !_client.isPreVerificationToken() &&
          !_client.isMfaConfigurationToken()) {
        _session = (jwt: jwt, refresh: _client.getRefreshToken());
      }
    } else if (session != null && _connecting == null) {
      // The session ended without a sign-out: a refresh failed. Try it once
      // more; without a connection this waits instead of signing out.
      await _storage.setItem('jwt_token', session.jwt);
      if (session.refresh != null) {
        await _storage.setItem('refresh_token', session.refresh);
      }
      return connect();
    }
    getIt<ICommunicationService>().fire(const UserLoadedEvent());
  }

  String _getMessage(dynamic e, BuildContext context) {
    final message =
        e is ThingsboardError
            ? (e.message ?? S.of(context).unknownError)
            : S.of(context).unknownError;

    return '${S.of(context).fatalApplicationErrorOccurred}\n$message';
  }

  void onInitError(dynamic e) {
    _overlayService.showAlertDialog(
      content:
          (context) => DialogContent(
            title: S.of(context).fatalError,
            message: _getMessage(e, context),
            ok: S.of(context).cancel,
          ),
    );
  }

  void onClientError(ThingsboardError e) {
    log('client on error: $e');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (Utils.isConnectionError(e)) {
        // While connecting, the message with the retry button is shown.
        if (_connecting == null) {
          _showConnectionMessage();
        }
        return;
      }
      _overlayService.showErrorNotification(
        (context) => e.message ?? S.of(context).unknownError,
      );
    });
    // A post-frame callback only runs if a frame is drawn.
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  static void onLoadFinished() {
    getIt<ILoadingService>().isLoading.value = false;
    log('client on load finish');
  }

  static void onLoadStarted() {
    getIt<ILoadingService>().isLoading.value = true;
    log('client on load');
  }

  @override
  Future<void> reInit({
    required String endpoint,
    required VoidCallback onDone,
    required ErrorCallback onAuthError,
  }) async {
    log('TbClient:reinit()');
   await  _client.reInit(endpoint);
    onDone();
  }
}
