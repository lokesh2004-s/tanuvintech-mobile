// SPDX-FileCopyrightText: Copyright Tanuvintech
// Tanuvintech code, not derived from flutter_thingsboard_app.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/config/themes/tb_text_styles.dart';
import 'package:thingsboard_app/constants/assets_path.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/alarm/alarms_base.dart';
import 'package:thingsboard_app/modules/dashboard/domain/entites/dashboard_arguments.dart';
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/tvt/home/tvt_home_data.dart';
import 'package:thingsboard_app/tvt/retry.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';
import 'package:thingsboard_app/utils/services/tb_client_service/i_tb_client_service.dart';
import 'package:thingsboard_app/utils/translation_utils.dart';

/// First page of a tenant or customer: what needs a look now, then the dashboards.
class TvtHomePage extends StatefulWidget {
  const TvtHomePage({this.loadAttention, this.loadDashboards, super.key});

  /// Other sources, for tests.
  final Future<TvtAttention> Function()? loadAttention;
  final Future<List<DashboardInfo>> Function()? loadDashboards;

  @override
  State<TvtHomePage> createState() => _TvtHomePageState();
}

class _TvtHomePageState extends State<TvtHomePage> {
  late Future<TvtAttention> _attention;
  late Future<List<DashboardInfo>> _dashboards;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _attention =
        readWithRetry(
          widget.loadAttention ??
              () => TvtHomeData.attention(getIt<ITbClientService>().client),
        );
    _dashboards =
        readWithRetry(
          widget.loadDashboards ??
              () => TvtHomeData.dashboards(getIt<ITbClientService>().client),
        );
  }

  Future<void> _reload() async {
    setState(_load);
    // Errors are shown in the page.
    await Future.wait([
      _attention.then<void>((_) {}, onError: (_) {}),
      _dashboards.then<void>((_) {}, onError: (_) {}),
    ]);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: RefreshIndicator(
      onRefresh: _reload,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: SvgPicture.asset(
              ThingsboardImage.logoWithTitle,
              height: 28,
              semanticsLabel: 'Tanuvintech',
            ),
          ),
          const SizedBox(height: 20),
          _part(_attention, _attentionPart),
          _part(_dashboards, _dashboardsPart),
        ],
      ),
    ),
  );

  Widget _part<T>(Future<T> future, Widget Function(BuildContext, T) builder) =>
      FutureBuilder<T>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          if (snapshot.hasError) {
            return Padding(
              padding: const EdgeInsets.only(top: 16),
              child: TvtCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    spacing: 8,
                    children: [
                      Text(S.of(context).somethingWentWrong),
                      OutlinedButton(
                        onPressed: _reload,
                        child: Text(S.of(context).tryAgain),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
          return builder(context, snapshot.data as T);
        },
      );

  Widget _attentionPart(BuildContext context, TvtAttention data) {
    final s = S.of(context);
    final alarms = data.firstAlarms(TvtHomeData.rows);
    final silent = data.silentDevices.take(TvtHomeData.rows - alarms.length);
    final severities =
        AlarmSeverity.values
            .where((severity) => (data.alarms[severity]?.total ?? 0) > 0)
            .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TvtCard(
          color: AppColors.cream,
          onTap: () => context.push('/devices'),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 14,
              children: [
                Row(
                  spacing: 16,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 6,
                        children: [
                          Text(
                            data.waiting > 0
                                ? s.homeAttention(data.waiting)
                                : data.devices > 0
                                ? s.homeClear
                                : s.homeNew,
                            style: TbTextStyles.titleMedium.copyWith(
                              fontSize: 22,
                              color: AppColors.primaryNavy,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if (data.devices > 0)
                            Text(
                              s.homeReporting(data.active, data.devices),
                              style: TbTextStyles.bodyMedium.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (data.devices > 0)
                      TvtRing(part: data.active, total: data.devices, size: 84),
                  ],
                ),
                if (severities.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final severity in severities)
                        TvtPill(
                          '${severity.getTranslatedAlarmSeverity(context)} ${data.alarms[severity]!.total}',
                          severity.toColor(),
                        ),
                    ],
                  ),
              ],
            ),
          ),
        ),
        TvtSectionTitle(
          s.homeQueue,
          action: s.homeAllAlarms,
          onAction: () => context.push('/alarms'),
        ),
        TvtCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (data.waiting == 0)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(s.homeQueueEmpty),
                ),
              for (final (i, alarm) in alarms.indexed) ...[
                if (i > 0) const Divider(height: 1),
                _row(
                  alarm.type,
                  '${alarm.severity.getTranslatedAlarmSeverity(context)} · ${alarm.originatorName ?? ''}',
                  alarm.severity.toColor(),
                  () => context.push('/alarms/alarmDetails/${alarm.id?.id}'),
                ),
              ],
              for (final (i, device) in silent.indexed) ...[
                if (i > 0 || alarms.isNotEmpty) const Divider(height: 1),
                _row(
                  device.field('name') ?? '',
                  s.homeNoData,
                  AppColors.stateOff,
                  // translate-me-ignore-next-line
                  () => context.push('/deviceList?active=false'),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _dashboardsPart(BuildContext context, List<DashboardInfo> dashboards) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TvtSectionTitle(
          s.homeScreens,
          action: dashboards.isEmpty ? null : s.homeAllScreens,
          onAction: () => context.push('/dashboards'),
        ),
        TvtCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (dashboards.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(s.noDashboardsFound),
                ),
              for (final (i, dashboard) in dashboards.indexed) ...[
                if (i > 0) const Divider(height: 1),
                _row(
                  dashboard.title,
                  null,
                  AppColors.accentAmber,
                  () => context.push(
                    '/dashboard',
                    extra: DashboardArgumentsEntity(
                      id: dashboard.id!.id!,
                      title: dashboard.title,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _row(String title, String? text, Color color, VoidCallback onTap) =>
      InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          child: Row(
            spacing: 14,
            children: [
              Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TbTextStyles.labelLarge.copyWith(
                        color: AppColors.primaryNavy,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (text != null)
                      Text(
                        text,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TbTextStyles.bodyMedium.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward,
                size: 20,
                color: AppColors.primaryNavy,
              ),
            ],
          ),
        ),
      );
}
