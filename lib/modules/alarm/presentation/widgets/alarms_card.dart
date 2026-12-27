// Modified by Tanuvintech: own alarm card.
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/modules/alarm/alarms_base.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';
import 'package:thingsboard_app/utils/translation_utils.dart';

class AlarmCard extends StatefulWidget {
  const AlarmCard({super.key, required this.alarm});
  final AlarmInfo alarm;

  @override
  State<StatefulWidget> createState() => _AlarmCardState();
}

class _AlarmCardState extends State<AlarmCard> {
  final entityDateFormat = DateFormat('yyyy-MM-dd HH:mm');

  @override
  Widget build(BuildContext context) {
    final alarm = widget.alarm;
    return TvtCardContent(
      title: alarm.type,
      trailing: TvtPill(
        alarm.severity.getTranslatedAlarmSeverity(context),
        alarm.severity.toColor(),
      ),
      values: [
        (S.of(context).originator, alarm.originatorName),
        (
          S.of(context).startTime,
          entityDateFormat.format(
            DateTime.fromMillisecondsSinceEpoch(alarm.createdTime!),
          ),
        ),
        (S.of(context).status, alarm.status.getTranslatedAlarmStatus(context)),
      ],
      opens: true,
    );
  }
}
