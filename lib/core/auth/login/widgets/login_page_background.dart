// SPDX-FileCopyrightText: Copyright Tanuvintech
// Tanuvintech code, not derived from flutter_thingsboard_app.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Picture at the top of the pages before sign-in; the form lies over its lower edge.
class LoginPageBackground extends StatelessWidget {
  const LoginPageBackground({super.key});

  static double pictureHeight(BuildContext context) =>
      (MediaQuery.sizeOf(context).height * .36).clamp(140, 360);

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: SizedBox(
      width: double.infinity,
      height: pictureHeight(context),
      child: SvgPicture.asset(
        'assets/images/tvt_login_field.svg',
        fit: BoxFit.cover,
        alignment: const Alignment(0, .4),
        excludeFromSemantics: true,
      ),
    ),
  );
}
