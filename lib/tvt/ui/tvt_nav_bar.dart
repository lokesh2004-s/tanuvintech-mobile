// SPDX-FileCopyrightText: Copyright Tanuvintech
// Tanuvintech code, not derived from flutter_thingsboard_app.
import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/modules/main/model/main_navigation_item.dart';

/// Main menu: a rounded navy bar that floats over the page edge; the open page is an amber pill with its name.
class TvtNavBar extends StatelessWidget {
  const TvtNavBar({
    required this.items,
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  final List<TbMainNavigationItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    minimum: const EdgeInsets.fromLTRB(16, 6, 16, 12),
    child: Container(
      height: 64,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.primaryNavy,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              flex: i == currentIndex ? 2 : 1,
              child: _entry(items[i], i, i == currentIndex),
            ),
        ],
      ),
    ),
  );

  Widget _entry(TbMainNavigationItem item, int index, bool selected) {
    final color = selected ? AppColors.primaryNavy : AppColors.navText;
    return Semantics(
      button: true,
      selected: selected,
      label: item.title,
      excludeSemantics: true,
      child: Material(
        color: selected ? AppColors.accentAmber : Colors.transparent,
        borderRadius: BorderRadius.circular(100),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onTap(index),
          child: SizedBox.expand(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(item.icon, size: 25, color: color),
                    if (item.showAdditionalIcon &&
                        item.additionalIconSmall != null)
                      Positioned(
                        top: -2,
                        right: -4,
                        child: item.additionalIconSmall!,
                      ),
                  ],
                ),
                if (selected)
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        item.title,
                        maxLines: 1,
                        style: TbTextStyles.labelMedium.copyWith(
                          color: color,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
