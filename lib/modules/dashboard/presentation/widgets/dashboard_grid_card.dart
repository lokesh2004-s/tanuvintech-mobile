// Modified by Tanuvintech: own dashboard card.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:thingsboard_app/constants/assets_path.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/utils.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';

class DashboardGridCard extends StatefulWidget {
  const DashboardGridCard({super.key, required this.dashboard});
  final DashboardInfo dashboard;

  @override
  State<StatefulWidget> createState() => _DashboardGridCardState();
}

class _DashboardGridCardState extends State<DashboardGridCard> {
  _DashboardGridCardState() : super();

  @override
  void didUpdateWidget(DashboardGridCard oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    final hasImage = widget.dashboard.image != null;
    Widget image;
    if (hasImage) {
      image = Utils.imageFromTbImage(context, getIt<ITbClientService>().client, widget.dashboard.image);
    } else {
      image = SvgPicture.asset(
        ThingsboardImage.dashboardPlaceholder,
        semanticsLabel: 'Dashboard',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: FittedBox(
            clipBehavior: Clip.hardEdge,
            fit: BoxFit.cover,
            child: image,
          ),
        ),
        Ink(
          color: AppColors.cream,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Text(
            widget.dashboard.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TbTextStyles.labelMedium.copyWith(
              color: AppColors.primaryNavy,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}
