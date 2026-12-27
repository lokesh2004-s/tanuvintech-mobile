// Modified by Tanuvintech: values in a card.
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:thingsboard_app/core/entity/entity_details_page.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';

class AssetDetailsPage extends EntityDetailsPage<AssetInfo> {
  AssetDetailsPage(String assetId, {super.key})
    : super(
        entityId: assetId,
        defaultTitle: 'Asset',
        subTitle: S.current.assetDetails,
      );
  final tbClient = getIt<ITbClientService>().client;
  @override
  Future<AssetInfo?> fetchEntity(String id) {
    return tbClient.getAssetService().getAssetInfo(id);
  }

  @override
  Widget buildEntityDetails(BuildContext context, AssetInfo entity) {
    final s = S.of(context);
    return TvtDetails([
      (s.assetName, entity.name),
      (s.type, entity.type),
      (s.label, entity.label),
      (s.assignedToCustomer, entity.customerTitle),
    ]);
  }
}
