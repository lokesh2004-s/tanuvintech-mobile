// Modified by Tanuvintech: own card, a tap opens the entry.
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:thingsboard_app/config/routes/v2/routes_config/routes/audit_log_routes.dart';
import 'package:thingsboard_app/core/context/tb_context.dart';
import 'package:thingsboard_app/core/entity/entities_base.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/audit_log/audit_log_details_page.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/translation_utils.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';

mixin AuditLogsBase on EntitiesBase<AuditLog, TimePageLink> {
  @override
  String title(BuildContext context) => S.of(context).auditLogs;

  @override
  String noItemsFoundText(BuildContext context) =>
      S.of(context).noAuditLogsFound;
  final tbClient = getIt<ITbClientService>().client;
  @override
  Future<PageData<AuditLog>> fetchEntities(
    TimePageLink pageLink, {
    bool refresh = false,
  }) {
    return tbClient.getAuditLogService().getAuditLogs(pageLink);
  }

  @override
  void onEntityTap(AuditLog auditLog, WidgetRef ref) {}

  @override
  Widget buildEntityListCard(BuildContext context, AuditLog auditLog) {
    return _buildEntityListCard(context, auditLog);
  }

  Widget _buildEntityListCard(BuildContext context, AuditLog auditLog) {
    return AuditLogCard(auditLog: auditLog);
  }
}

class AuditLogCard extends StatefulWidget {
  const AuditLogCard({super.key, required this.auditLog});
  final AuditLog auditLog;

  @override
  State<StatefulWidget> createState() => _AuditLogCardState();
}

class _AuditLogCardState extends State<AuditLogCard> {
  final entityDateFormat = DateFormat('yyyy-MM-dd HH:mm');

  @override
  void didUpdateWidget(AuditLogCard oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    final log = widget.auditLog;
    return InkWell(
      onTap: () => _auditLogDetails(log),
      child: TvtCardContent(
        title: log.entityName ?? '',
        trailing: TvtPill(
          log.actionStatus.getTranslatedActionStatus(context),
          log.actionStatus == ActionStatus.SUCCESS
              ? AppColors.stateOk
              : AppColors.textError,
        ),
        values: [
          (S.of(context).type, log.actionType.getTranslatedActionType(context)),
          (
            S.of(context).entityType,
            log.entityId.entityType.getTranslatedEntityType(context),
          ),
          (
            S.of(context).created,
            entityDateFormat.format(
              DateTime.fromMillisecondsSinceEpoch(log.createdTime!),
            ),
          ),
        ],
        opens: true,
      ),
    );
  }

  void _auditLogDetails(AuditLog auditLog) {
    context.push(AuditLogRoutes.auditLogDetais, extra: auditLog);
  }
}
