// Modified by Tanuvintech: the app talks to one server, fixed at build time (no region list).
import 'package:flutter/foundation.dart';
import 'package:thingsboard_app/constants/app_constants.dart';
import 'package:thingsboard_app/utils/services/endpoint/i_endpoint_service.dart';

class EndpointService implements IEndpointService {
  final _endpoint = ValueNotifier<String?>(
    ThingsboardAppConstants.thingsBoardApiEndpoint,
  );

  @override
  ValueListenable<String?> get listenEndpointChanges => _endpoint;

  @override
  Future<String> getEndpoint() async => getCachedEndpoint();

  @override
  Future<bool> isCustomEndpoint() async => false;

  @override
  String getCachedEndpoint() => ThingsboardAppConstants.thingsBoardApiEndpoint;
}
