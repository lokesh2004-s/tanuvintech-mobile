// SPDX-FileCopyrightText: Copyright Tanuvintech
// Tanuvintech code, not derived from flutter_thingsboard_app.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';

/// White card with a line around it; tappable when [onTap] is given.
class TvtCard extends StatelessWidget {
  const TvtCard({required this.child, this.color, this.onTap, super.key});

  final Widget child;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: color ?? AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: const BorderSide(color: AppColors.bordersLight),
    ),
    clipBehavior: Clip.antiAlias,
    child: onTap == null ? child : InkWell(onTap: onTap, child: child),
  );
}

/// Inside of an entity card: name on a cream strip, below it the values with their labels, two in a row.
class TvtCardContent extends StatelessWidget {
  const TvtCardContent({
    required this.title,
    this.leading,
    this.trailing,
    this.values = const [],
    this.footer,
    this.opens = false,
    super.key,
  });

  final String title;
  final Widget? leading;
  final Widget? trailing;

  /// Shows an arrow: a tap on the card opens something.
  final bool opens;
  final List<(String, String?)> values;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final shown = values.where((v) => v.$2?.isNotEmpty == true).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Ink(
          color: AppColors.cream,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
            child: Row(
              spacing: 10,
              children: [
                if (leading != null) leading!,
                Expanded(
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TbTextStyles.titleXs.copyWith(
                      color: AppColors.primaryNavy,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                if (trailing != null) trailing!,
                if (opens)
                  const Icon(
                    Icons.arrow_forward,
                    size: 20,
                    color: AppColors.primaryNavy,
                  ),
              ],
            ),
          ),
        ),
        if (shown.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            child: Column(
              spacing: 10,
              children: [
                for (var i = 0; i < shown.length; i += 2)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      Expanded(child: _value(shown[i])),
                      if (i + 1 < shown.length)
                        Expanded(child: _value(shown[i + 1])),
                    ],
                  ),
              ],
            ),
          ),
        if (footer != null) ...[const Divider(height: 1), footer!],
      ],
    );
  }

  Widget _value((String, String?) value) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        value.$1,
        style: TbTextStyles.labelSmall.copyWith(color: AppColors.textTertiary),
      ),
      Text(
        value.$2!,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TbTextStyles.labelMedium.copyWith(color: AppColors.primaryNavy),
      ),
    ],
  );
}

/// State or severity: a coloured dot and dark text, readable in every colour.
class TvtPill extends StatelessWidget {
  const TvtPill(this.text, this.color, {super.key});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(100),
      border: Border.all(color: AppColors.bordersLight),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        Text(
          text,
          style: TbTextStyles.labelSmall.copyWith(
            color: AppColors.primaryNavy,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

/// Share of [part] in [total] as a ring with the percentage in the middle.
class TvtRing extends StatelessWidget {
  const TvtRing({
    required this.part,
    required this.total,
    this.size = 76,
    super.key,
  });

  final int part;
  final int total;
  final double size;

  @override
  Widget build(BuildContext context) {
    final share = total > 0 ? part / total : 0.0;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _RingPainter(share),
        child: Center(
          child: Text(
            '${(share * 100).floor()}%',
            textScaler: TextScaler.noScaling,
            style: TbTextStyles.labelLarge.copyWith(
              color: AppColors.primaryNavy,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.share);

  final double share;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(5);
    final paint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 9
          ..color = const Color(0xFFE3D8C3);
    canvas.drawArc(rect, 0, 2 * pi, false, paint);
    if (share > 0) {
      paint.color = AppColors.primaryNavy;
      canvas.drawArc(rect, -pi / 2, 2 * pi * share, false, paint);
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.share != share;
}

/// Title of a part of a page, with an optional link at the end.
class TvtSectionTitle extends StatelessWidget {
  const TvtSectionTitle(this.text, {this.action, this.onAction, super.key});

  final String text;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 8),
    child: Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: TbTextStyles.titleXs.copyWith(
              color: AppColors.primaryNavy,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        if (action != null)
          TextButton(onPressed: onAction, child: Text(action!)),
      ],
    ),
  );
}

/// Values of one record: label above value, a line between the rows.
class TvtDetails extends StatelessWidget {
  const TvtDetails(this.values, {super.key});

  final List<(String, String?)> values;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
    child: TvtCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, (label, value)) in values.indexed) ...[
            if (i > 0) const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    label,
                    style: TbTextStyles.labelSmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                  Text(
                    value?.isNotEmpty == true ? value! : '–',
                    style: TbTextStyles.labelLarge.copyWith(
                      color: AppColors.primaryNavy,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

/// A count with its state; opens the list of these devices.
class TvtCountTile extends StatelessWidget {
  const TvtCountTile({
    required this.label,
    required this.color,
    required this.count,
    required this.onTap,
    super.key,
  });

  final String label;
  final Color color;

  /// Null while it is counted.
  final int? count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      child: Row(
        spacing: 8,
        children: [
          Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TbTextStyles.labelSmall.copyWith(
                color: AppColors.primaryNavy,
              ),
            ),
          ),
          Text(
            count?.toString() ?? '…',
            style: TbTextStyles.labelMedium.copyWith(
              color: AppColors.primaryNavy,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    ),
  );
}
