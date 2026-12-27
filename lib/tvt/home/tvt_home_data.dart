// SPDX-FileCopyrightText: Copyright Tanuvintech
// Tanuvintech code, not derived from flutter_thingsboard_app.
import 'package:thingsboard_app/thingsboard_client.dart';
import 'package:thingsboard_app/utils/services/entity_query_api.dart';

typedef SeverityAlarms = ({int total, List<AlarmInfo> newest});

/// What needs a look now: open alarms by severity and the devices that send no data.
class TvtAttention {
  const TvtAttention({
    required this.active,
    required this.inactive,
    required this.alarms,
    required this.silentDevices,
  });

  final int active;
  final int inactive;
  final Map<AlarmSeverity, SeverityAlarms> alarms;
  final List<EntityData> silentDevices;

  int get devices => active + inactive;
  int get openAlarms => alarms.values.fold(0, (sum, a) => sum + a.total);
  int get waiting => openAlarms + inactive;

  /// The first [count] alarms: the most severe first, the newest first within a severity.
  List<AlarmInfo> firstAlarms(int count) =>
      AlarmSeverity.values
          .expand((s) => alarms[s]?.newest ?? const <AlarmInfo>[])
          .take(count)
          .toList();
}

abstract final class TvtHomeData {
  static const rows = 5;

  static Future<TvtAttention> attention(ThingsboardClient client) async {
    final (active, inactive, silent, alarms) =
        await (
          EntityQueryApi.countDevices(client, active: true),
          EntityQueryApi.countDevices(client, active: false),
          client.getEntityQueryService().findEntityDataByQuery(
            EntityQueryApi.createDefaultDeviceQuery(
              pageSize: rows,
              active: false,
            ),
          ),
          Future.wait(
            AlarmSeverity.values.map(
              (severity) => client.getAlarmService().getAllAlarmsV2(
                AlarmQueryV2(
                  TimePageLink(
                    rows,
                    0,
                    null,
                    SortOrder('createdTime', Direction.DESC),
                  ),
                  statusList: [AlarmSearchStatus.ACTIVE],
                  severityList: [severity],
                ),
              ),
            ),
          ),
        ).wait;
    return TvtAttention(
      active: active,
      inactive: inactive,
      silentDevices: silent.data,
      alarms: {
        for (final (i, page) in alarms.indexed)
          AlarmSeverity.values[i]: (
            total: page.totalElements,
            newest: page.data,
          ),
      },
    );
  }

  static Future<List<DashboardInfo>> dashboards(ThingsboardClient client) async {
    final link = PageLink(rows, 0, null, SortOrder('createdTime', Direction.DESC));
    final service = client.getDashboardService();
    final page =
        client.isTenantAdmin()
            ? await service.getTenantDashboards(link, mobile: true)
            : await service.getCustomerDashboards(
              client.getAuthUser()!.customerId!,
              link,
              mobile: true,
            );
    return page.data;
  }
}
