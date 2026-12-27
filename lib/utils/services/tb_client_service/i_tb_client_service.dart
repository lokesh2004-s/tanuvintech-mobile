// Modified by Tanuvintech: start without a connection.
import 'dart:ui';

import 'package:thingsboard_app/thingsboard_client.dart';

abstract interface class ITbClientService {
  Future<void> init();
  ThingsboardClient get client;

  /// Starts the saved session. While the server cannot be reached it keeps the
  /// session and asks the user to retry.
  Future<void> connect();

  /// Call before a sign-out: the saved session must not come back.
  void forgetSession();
  Future<void> reInit({
    required String endpoint,
    required VoidCallback onDone,
    required ErrorCallback onAuthError,
  });
}
