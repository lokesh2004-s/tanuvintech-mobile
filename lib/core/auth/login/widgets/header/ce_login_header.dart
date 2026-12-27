// Modified by Tanuvintech: Tanuvintech logo in its own colours.
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thingsboard_app/constants/assets_path.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          SvgPicture.asset(
            ThingsboardImage.logoWithTitle,
            height: 34,
          ),
        ],
      ),
    );
  }
}
