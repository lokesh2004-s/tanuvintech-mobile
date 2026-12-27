// Modified by Tanuvintech: own asset card; Tanuvintech colours and corners.
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:thingsboard_app/config/routes/router.dart';
import 'package:thingsboard_app/core/entity/entities_base.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';

mixin AssetsBase on EntitiesBase<AssetInfo, PageLink> {
  @override
  String title(BuildContext context) => S.of(context).assets;

  @override
  String noItemsFoundText(BuildContext context) =>
      S.of(context).noAssetsFound;
  final tbClient = getIt<ITbClientService>().client;
  @override
  Future<PageData<AssetInfo>> fetchEntities(
    PageLink pageLink, {
    bool refresh = false,
  }) {
    if (tbClient.isTenantAdmin()) {
      return tbClient.getAssetService().getTenantAssetInfos(pageLink);
    } else {
      return tbClient.getAssetService().getCustomerAssetInfos(
        tbClient.getAuthUser()!.customerId!,
        pageLink,
      );
    }
  }

  @override
  void onEntityTap(AssetInfo asset, WidgetRef ref) {
    if (asset.id?.id != null) {
      getIt<ThingsboardAppRouter>().navigateTo('/assets/asset/${asset.id!.id}');
    }
  }

  @override
  Widget buildEntityListCard(BuildContext context, AssetInfo asset) {
    return _buildCard(context, asset);
  }

  @override
  Widget buildEntityListWidgetCard(BuildContext context, AssetInfo asset) {
    return _buildListWidgetCard(context, asset);
  }

  @override
  Widget buildEntityGridCard(BuildContext context, AssetInfo asset) {
    return Text(asset.name);
  }

  Widget _buildCard(BuildContext context, AssetInfo asset) {
    return TvtCardContent(
      title: asset.name,
      values: [
        (S.of(context).type, asset.type),
        (S.of(context).label, asset.label),
        (S.of(context).customer, asset.customerTitle),
        (S.of(context).created, entityDate(asset.createdTime)),
      ],
    );
  }

  Widget _buildListWidgetCard(BuildContext context, AssetInfo asset) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        asset.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF1B2543),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.7,
                        ),
                      ),
                      if (asset.label?.isNotEmpty == true)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            asset.label!,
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
                      Text(
                        asset.type,
                        style: const TextStyle(
                          color: Color(0xFF62667A),
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                          height: 1.33,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
