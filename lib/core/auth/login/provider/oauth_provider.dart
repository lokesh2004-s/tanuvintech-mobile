// Modified by Tanuvintech: QR sign-in removed (it could switch the app to another server).
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/utils/services/device_info/i_device_info_service.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';

part 'oauth_provider.g.dart';

@riverpod
Future<LoginMobileInfo> oauth(Ref ref) async {
  final tbClient = getIt<ITbClientService>().client;
  final deviceInfoService = getIt<IDeviceInfoService>();
  try {
    final loginInfo = await tbClient.getMobileService().getLoginMobileInfo(
      MobileInfoQuery(
        packageName: deviceInfoService.getApplicationId(),
        platformType: deviceInfoService.getPlatformType(),
      ),
    );

    if (loginInfo != null) {
      return LoginMobileInfo(
        oAuth2Clients: loginInfo.oAuth2Clients,
        storeInfo: loginInfo.storeInfo,
        versionInfo: loginInfo.versionInfo,
      );
    }
  } catch (_) {}
  return LoginMobileInfo(
    oAuth2Clients: const [],
    storeInfo: null,
    versionInfo: null,
  );
}
