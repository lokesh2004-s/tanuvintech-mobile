// Modified by Tanuvintech: Back from a device's dashboard returns to the device list; own device card; Tanuvintech colours and corners.
import 'dart:core';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:thingsboard_app/config/routes/v2/router_2.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/constants/assets_path.dart';
import 'package:thingsboard_app/core/entity/entities_base.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/dashboard/domain/entites/dashboard_arguments.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';
import 'package:thingsboard_app/utils/services/device_profile/device_profile_cache.dart';
import 'package:thingsboard_app/utils/services/device_profile/model/cached_device_profile.dart';
import 'package:thingsboard_app/utils/services/entity_query_api.dart';
import 'package:thingsboard_app/utils/services/overlay_service/i_overlay_service.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/utils.dart';

mixin DevicesBase on EntitiesBase<EntityData, EntityDataQuery> {
  final IOverlayService overlayService = getIt();
  @override
  String title(BuildContext context) => S.of(context).devices(2);

  @override
  String noItemsFoundText(BuildContext context) =>
      S.of(context).noDevicesFound;
  final tbClient = getIt<ITbClientService>().client;
  @override
  Future<PageData<EntityData>> fetchEntities(
    EntityDataQuery dataQuery, {
    bool refresh = false,
  }) {
    return tbClient.getEntityQueryService().findEntityDataByQuery(dataQuery);
  }

  @override
  Future<void> onEntityTap(EntityData device, WidgetRef ref) async {
    final profile = await DeviceProfileCache.getDeviceProfileInfo(
      tbClient,
      device.field('type')!,
      device.entityId.id!,
    );
    if (profile.info.defaultDashboardId != null) {
      final dashboardId = profile.info.defaultDashboardId!.id!;
      final state = Utils.createDashboardEntityState(
        device.entityId,
        entityName: device.field('name'),
        entityLabel: device.field('label'),
      );
          globalNavigatorKey.currentContext?.push(
          '/dashboard',
          extra: DashboardArgumentsEntity(
            id: dashboardId,
            title: device.field('name'),
            state: state,
            hideToolbar: false,
            animate: false,
          ),
        );
    } else {
      if (tbClient.isTenantAdmin()) {
        overlayService.showWarnNotification(
          (context) =>
              S.of(context).mobileDashboardShouldBeConfiguredInDeviceProfile,
        );
      }
    }
  }

  @override
  Widget buildEntityListCard(BuildContext context, EntityData device) {
    return _buildEntityListCard(context, device, false);
  }

  @override
  Widget buildEntityListWidgetCard(BuildContext context, EntityData device) {
    return _buildEntityListCard(context, device, true);
  }

  @override
  Widget buildEntityGridCard(BuildContext context, EntityData device) {
    return Text(device.field('name')!);
  }

  bool displayCardImage(bool listWidgetCard) => listWidgetCard;

  Widget _buildEntityListCard(
    BuildContext context,
    EntityData device,
    bool listWidgetCard,
  ) {
    return DeviceCard(
      device: device,
      listWidgetCard: listWidgetCard,
      displayImage: displayCardImage(listWidgetCard),
    );
  }
}

class DeviceQueryController extends PageKeyController<EntityDataQuery> {
  DeviceQueryController({
    int pageSize = 20,
    String? searchText,
    String? deviceType,
    bool? active,
  }) : super(
         EntityQueryApi.createDefaultDeviceQuery(
           pageSize: pageSize,
           searchText: searchText,
           deviceType: deviceType,
           active: active,
         ),
       );

  @override
  EntityDataQuery nextPageKey(EntityDataQuery pageKey) => pageKey.next();

  void onSearchText(String searchText) {
    value.pageKey.pageLink.page = 0;
    value.pageKey.pageLink.textSearch = searchText;
    notifyListeners();
  }
}

class DeviceCard extends StatefulWidget {
  const DeviceCard({
    super.key,
    required this.device,
    this.listWidgetCard = false,
    this.displayImage = false,
  });
  final EntityData device;
  final bool listWidgetCard;
  final bool displayImage;

  @override
  State<StatefulWidget> createState() => _DeviceCardState();
}

class _DeviceCardState extends State<DeviceCard> {
  final entityDateFormat = DateFormat('yyyy-MM-dd');

  late Future<CachedDeviceProfileInfo> deviceProfileFuture;
  final tbClient = getIt<ITbClientService>().client;
  @override
  void initState() {
    super.initState();
    if (widget.displayImage || !widget.listWidgetCard) {
      deviceProfileFuture = DeviceProfileCache.getDeviceProfileInfo(
        tbClient,
        widget.device.field('type')!,
        widget.device.entityId.id!,
      );
    }
  }

  @override
  void didUpdateWidget(DeviceCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.displayImage || !widget.listWidgetCard) {
      final oldDevice = oldWidget.device;
      final device = widget.device;
      if (oldDevice.field('type')! != device.field('type')!) {
        deviceProfileFuture = DeviceProfileCache.getDeviceProfileInfo(
          tbClient,
          widget.device.field('type')!,
          widget.device.entityId.id!,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.listWidgetCard) {
      return buildListWidgetCard(context);
    } else {
      return buildCard(context);
    }
  }

  Widget buildCard(BuildContext context) {
    final device = widget.device;
    final active = device.attribute('active') == 'true';
    return FutureBuilder<CachedDeviceProfileInfo>(
      future: deviceProfileFuture,
      builder: (context, snapshot) {
        final info = snapshot.data?.info;
        return TvtCardContent(
          title: device.field('name')!,
          leading:
              widget.displayImage && info?.image != null
                  ? ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox.square(
                      dimension: 40,
                      child: Utils.imageFromTbImage(
                        context,
                        tbClient,
                        info!.image,
                      ),
                    ),
                  )
                  : null,
          trailing: TvtPill(
            active ? S.of(context).active : S.of(context).inactive,
            active ? AppColors.stateOk : AppColors.stateOff,
          ),
          values: [
            (S.of(context).type, device.field('type')),
            (S.of(context).label, device.field('label')),
            (
              S.of(context).created,
              entityDateFormat.format(
                DateTime.fromMillisecondsSinceEpoch(device.createdTime!),
              ),
            ),
          ],
          opens: info?.defaultDashboardId != null,
        );
      },
    );
  }

  Widget buildListWidgetCard(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.displayImage)
          Container(
            width: 58,
            height: 58,
            decoration: const BoxDecoration(
              // color: Color(0xFFEEEEEE),
              borderRadius: BorderRadius.horizontal(left: Radius.circular(4)),
            ),
            child: FutureBuilder<CachedDeviceProfileInfo>(
              future: deviceProfileFuture,
              builder: (context, snapshot) {
                if (snapshot.hasData &&
                    snapshot.connectionState == ConnectionState.done) {
                  final profile = snapshot.data!;
                  Widget image;
                  BoxFit imageFit;
                  if (profile.info.image != null) {
                    image = Utils.imageFromTbImage(
                      context,
                      tbClient,
                      profile.info.image,
                    );
                    imageFit = BoxFit.contain;
                  } else {
                    image = SvgPicture.asset(
                      ThingsboardImage.deviceProfilePlaceholder,
                      colorFilter: ColorFilter.mode(
                        Theme.of(context).primaryColor,
                        BlendMode.overlay,
                      ),
                      semanticsLabel: 'Device',
                    );
                    imageFit = BoxFit.cover;
                  }
                  return ClipRRect(
                    borderRadius: const BorderRadius.horizontal(
                      left: Radius.circular(4),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: FittedBox(fit: imageFit, child: image),
                        ),
                      ],
                    ),
                  );
                } else {
                  return Center(
                    child: RefreshProgressIndicator(
                      valueColor: AlwaysStoppedAnimation(
                        Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  );
                }
              },
            ),
          ),
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 16),
            child: Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        widget.device.field('name')!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF1B2543),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 20 / 14,
                        ),
                      ),
                    ),
                  ],
                ),
                if (widget.device.field('label')?.isNotEmpty == true)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      widget.device.field('label')!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF62667A),
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                        fontStyle: FontStyle.italic,
                        height: 16 / 12,
                      ),
                    ),
                  ),
                const SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.device.field('type')!,
                      style: const TextStyle(
                        color: Color(0xFF62667A),
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                        height: 16 / 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
