// Modified by Tanuvintech: own row.
import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/modules/main/model/main_navigation_item.dart';

class MoreMenuItemWidget extends StatelessWidget {
  const MoreMenuItemWidget(
    this.menuItem, {
    required this.onTap,
    this.color,
    this.showTrailing = true,
    super.key,
  });

  final TbMainNavigationItem menuItem;
  final VoidCallback onTap;
  final Color? color;
  final bool showTrailing;

  @override
  Widget build(BuildContext context) {
    final main = color ?? AppColors.primaryNavy;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          spacing: 14,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(menuItem.icon, color: main, size: 22),
            ),
            Expanded(
              child: Text(
                menuItem.title,
                style: TbTextStyles.labelLarge.copyWith(color: main),
              ),
            ),
            if (showTrailing) Icon(Icons.arrow_forward, size: 20, color: main),
          ],
        ),
      ),
    );
  }
}
