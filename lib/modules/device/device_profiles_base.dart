// Modified by Tanuvintech: own device overview and profile cards.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/routes/router.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/constants/assets_path.dart';
import 'package:thingsboard_app/core/entity/entities_base.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';
import 'package:thingsboard_app/utils/services/device_profile/device_profile_cache.dart';
import 'package:thingsboard_app/utils/services/device_profile/model/cached_device_profile.dart';
import 'package:thingsboard_app/utils/services/entity_query_api.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/utils.dart';

mixin DeviceProfilesBase on EntitiesBase<DeviceProfileInfo, PageLink> {
  final RefreshDeviceCounts refreshDeviceCounts = RefreshDeviceCounts();

  @override
  String title(BuildContext context) => S.of(context).devices(2);

  @override
  String noItemsFoundText(BuildContext context) =>
      S.of(context).noDevicesFound;
  final tbClient = getIt<ITbClientService>().client;
  @override
  Future<PageData<DeviceProfileInfo>> fetchEntities(
    PageLink pageLink, {
    bool refresh = false,
  }) {
    return DeviceProfileCache.getDeviceProfileInfos(
      tbClient,
      pageLink,
      invalidateCache: refresh,
    );
  }

  @override
  void onEntityTap(DeviceProfileInfo deviceProfile, WidgetRef ref) {
    getIt<ThingsboardAppRouter>().navigateTo(
      '/deviceList?deviceType=${Uri.encodeComponent(deviceProfile.name)}',
    );
  }

  @override
  Future<void> onRefresh() {
    if (refreshDeviceCounts.onRefresh != null) {
      return refreshDeviceCounts.onRefresh!();
    } else {
      return Future.value();
    }
  }

  @override
  Widget? buildHeading(BuildContext context) {
    return AllDevicesCard(refreshDeviceCounts);
  }

  @override
  Widget buildEntityGridCard(
    BuildContext context,
    DeviceProfileInfo deviceProfile,
  ) {
    return DeviceProfileCard(deviceProfile);
  }

  @override
  double? gridChildAspectRatio() {
    return 156 / 200;
  }
}

class RefreshDeviceCounts {
  Future<void> Function()? onRefresh;
}

class AllDevicesCard extends StatefulWidget {
  const AllDevicesCard(this.refreshDeviceCounts, {super.key});
  final RefreshDeviceCounts refreshDeviceCounts;

  @override
  State<StatefulWidget> createState() => _AllDevicesCardState();
}

class _AllDevicesCardState extends State<AllDevicesCard> {
  final StreamController<int?> _activeDevicesCount =
      StreamController.broadcast();
  final StreamController<int?> _inactiveDevicesCount =
      StreamController.broadcast();
  final tbClient = getIt<ITbClientService>().client;
  @override
  void initState() {
    super.initState();
    widget.refreshDeviceCounts.onRefresh = _countDevices;
    _countDevices();
  }

  @override
  void didUpdateWidget(AllDevicesCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    widget.refreshDeviceCounts.onRefresh = _countDevices;
  }

  @override
  void dispose() {
    _activeDevicesCount.close();
    _inactiveDevicesCount.close();
    widget.refreshDeviceCounts.onRefresh = null;
    super.dispose();
  }

  Future<void> _countDevices() {
    _activeDevicesCount.add(null);
    _inactiveDevicesCount.add(null);
    final Future<int> activeDevicesCount = EntityQueryApi.countDevices(
      tbClient,
      active: true,
    );
    final Future<int> inactiveDevicesCount = EntityQueryApi.countDevices(
      tbClient,
      active: false,
    );
    final Future<List<int>> countsFuture = Future.wait([
      activeDevicesCount,
      inactiveDevicesCount,
    ]);
    countsFuture.then((counts) {
      if (mounted) {
        _activeDevicesCount.add(counts[0]);
        _inactiveDevicesCount.add(counts[1]);
      }
    });
    return countsFuture;
  }

  @override
  Widget build(BuildContext context) {
    void open(String query) =>
        getIt<ThingsboardAppRouter>().navigateTo('/deviceList$query');
    return StreamBuilder<int?>(
      stream: _activeDevicesCount.stream,
      builder:
          (context, activeSnapshot) => StreamBuilder<int?>(
            stream: _inactiveDevicesCount.stream,
            builder: (context, inactiveSnapshot) {
              final active = activeSnapshot.data;
              final inactive = inactiveSnapshot.data;
              return TvtCard(
                color: AppColors.cream,
                onTap: () => open(''),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    spacing: 14,
                    children: [
                      TvtRing(
                        part: active ?? 0,
                        total: (active ?? 0) + (inactive ?? 0),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 12),
                              child: Text(
                                S.of(context).allDevices,
                                style: TbTextStyles.titleXs.copyWith(
                                  color: AppColors.primaryNavy,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            TvtCountTile(
                              label: S.of(context).active,
                              color: AppColors.stateOk,
                              count: active,
                              // translate-me-ignore-next-line
                              onTap: () => open('?active=true'),
                            ),
                            TvtCountTile(
                              label: S.of(context).inactive,
                              color: AppColors.stateOff,
                              count: inactive,
                              // translate-me-ignore-next-line
                              onTap: () => open('?active=false'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
    );
  }
}

class DeviceProfileCard extends StatefulWidget {
  const DeviceProfileCard(this.deviceProfile, {super.key});
  final DeviceProfileInfo deviceProfile;

  @override
  State<StatefulWidget> createState() => _DeviceProfileCardState();
}

class _DeviceProfileCardState extends State<DeviceProfileCard> {
  late Future<CachedDeviceProfileInfo> countedProfile;

  @override
  void initState() {
    super.initState();
    _countDevices();
  }

  final tbClient = getIt<ITbClientService>().client;
  @override
  void didUpdateWidget(DeviceProfileCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    _countDevices();
  }

  void _countDevices() {
    countedProfile = DeviceProfileCache.getDevicesCount(
      tbClient,
      widget.deviceProfile.name,
    );
  }

  @override
  Widget build(BuildContext context) {
    final entity = widget.deviceProfile;
    final hasImage = entity.image != null;
    Widget image;
    if (hasImage) {
      image = Utils.imageFromTbImage(
        context,
        tbClient,
        entity.image,
        width: 64,
        height: 64,
      );
    } else {
      image = SvgPicture.asset(
        width: 64,
        height: 64,
        ThingsboardImage.deviceProfilePlaceholder,
        semanticsLabel: 'Device profile',
      );
    }
    void open(bool active) => getIt<ThingsboardAppRouter>().navigateTo(
      // translate-me-ignore-next-line
      '/deviceList?active=$active&deviceType=${Uri.encodeComponent(entity.name)}',
    );
    return FutureBuilder<CachedDeviceProfileInfo>(
      future: countedProfile,
      builder: (context, snapshot) {
        final counts =
            snapshot.connectionState == ConnectionState.done
                ? snapshot.data
                : null;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Ink(
                color: AppColors.cream,
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Expanded(child: image),
                    Text(
                      entity.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TbTextStyles.labelLarge.copyWith(
                        color: AppColors.primaryNavy,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            TvtCountTile(
              label: S.of(context).active,
              color: AppColors.stateOk,
              count: counts?.activeCount,
              onTap: () => open(true),
            ),
            TvtCountTile(
              label: S.of(context).inactive,
              color: AppColors.stateOff,
              count: counts?.inactiveCount,
              onTap: () => open(false),
            ),
            const SizedBox(height: 4),
          ],
        );
      },
    );
  }
}
