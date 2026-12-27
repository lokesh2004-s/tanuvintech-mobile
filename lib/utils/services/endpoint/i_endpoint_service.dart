// Modified by Tanuvintech: the app talks to one server, fixed at build time (no region list).
import 'package:flutter/foundation.dart';

/// Tells which server the app uses.
abstract interface class IEndpointService {
  Future<String> getEndpoint();

  Future<bool> isCustomEndpoint();

  String getCachedEndpoint();

  ValueListenable<String?> get listenEndpointChanges;
}
