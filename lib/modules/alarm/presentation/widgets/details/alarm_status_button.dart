// Modified by Tanuvintech: Tanuvintech colours and corners.
import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';

class AlarmStatusButton extends StatelessWidget {
  const AlarmStatusButton({required this.text, required this.onTap, this.main = false, super.key});

  final String text;
  final VoidCallback? onTap;

  /// The amber one of two buttons.
  final bool main;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style:
          main
              ? ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentAmber,
                foregroundColor: AppColors.primaryNavy,
              )
              : null,
      child: Text(
        text,
        style: TbTextStyles.titleXs,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
