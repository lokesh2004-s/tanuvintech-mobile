// SPDX-FileCopyrightText: Copyright Tanuvintech
// Tanuvintech code, not derived from flutter_thingsboard_app.
import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/constants/app_constants.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/utils/services/device_info/i_device_info_service.dart';
import 'package:thingsboard_app/utils/services/overlay_service/i_overlay_service.dart';
import 'package:url_launcher/url_launcher_string.dart';

/// Privacy policy, terms, licences and the app version.
class MorePageFooter extends StatelessWidget {
  const MorePageFooter({super.key});

  Future<void> _open(String url) async {
    var opened = false;
    try {
      opened = await launchUrlString(url, mode: LaunchMode.externalApplication);
    } catch (_) {}
    if (!opened) {
      getIt<IOverlayService>().showErrorNotification(
        (context) => S.of(context).cantLaunchUrlLink(url),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final version = getIt<IDeviceInfoService>().getBuildVersion();
    Widget link(String text, VoidCallback onPressed) => TextButton(
      onPressed: onPressed,
      child: Text(text, style: TbTextStyles.labelSmall),
    );
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              if (ThingsboardAppConstants.privacyPolicyUrl != '')
                link(
                  S.of(context).privacyPolicy,
                  () => _open(ThingsboardAppConstants.privacyPolicyUrl),
                ),
              if (ThingsboardAppConstants.termsOfUseUrl != '')
                link(
                  S.of(context).termsOfUse,
                  () => _open(ThingsboardAppConstants.termsOfUseUrl),
                ),
              link(
                S.of(context).openSourceLicenses,
                () => showLicensePage(
                  context: context,
                  applicationName: S.of(context).appTitle,
                  applicationVersion: version,
                ),
              ),
            ],
          ),
          Text(
            S.of(context).appVersion(version),
            style: TbTextStyles.labelSmall.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
