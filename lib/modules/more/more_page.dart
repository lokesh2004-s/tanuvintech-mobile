// Modified by Tanuvintech: title, cards, the whole page scrolls.
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:thingsboard_app/config/themes/app_colors.dart';
import 'package:thingsboard_app/core/auth/login/provider/login_provider.dart';
import 'package:thingsboard_app/core/usecases/user_details_usecase.dart';
import 'package:thingsboard_app/generated/l10n.dart';
import 'package:thingsboard_app/locator.dart';
import 'package:thingsboard_app/modules/main/model/main_navigation_item.dart';
import 'package:thingsboard_app/modules/main/providers/navigation_helper.dart';
import 'package:thingsboard_app/modules/main/providers/navigation_provider.dart';
import 'package:thingsboard_app/modules/more/more_menu_item_widget.dart';
import 'package:thingsboard_app/modules/more/profle_widget.dart';
import 'package:thingsboard_app/modules/more/widgets/more_page_footer.dart';
import 'package:thingsboard_app/tvt/ui/tvt_widgets.dart';
import 'package:thingsboard_app/utils/services/notification_service.dart';
import 'package:thingsboard_app/widgets/tb_app_bar.dart';

class MorePage extends HookConsumerWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final login = ref.watch(loginProvider);
    final items = ref.watch(navigationProvider.select((n) => n.morePages));
    final userDetails = getIt<UserDetailsUseCase>()(
      UserDetailsParams(
        firstName: login.user?.firstName ?? '',
        lastName: login.user?.lastName ?? '',
        email: login.user?.email ?? '',
      ),
    );
    useEffect(() {
      getIt<NotificationService>().updateNotificationsCount();
      return null;
    }, []);
    return Scaffold(
      appBar: TbAppBar(title: Text(S.of(context).more)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: [
          TvtCard(
            color: AppColors.cream,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ProfileWidget(userDetails: userDetails, user: login.user),
            ),
          ),
          const SizedBox(height: 16),
          TvtCard(
            child: Column(
              children: [
                for (final e in items) ...[
                  MoreMenuItemWidget(
                    TbMainNavigationItem(
                      title: NavigationHelper.getLocalizedTitle(
                        context,
                        e.id,
                        e.path,
                        e.title,
                      ),
                      icon: e.icon,
                      path: e.path,
                      showAdditionalIcon: e.showNotificationBadge,
                    ),
                    onTap: () => context.push(e.path),
                  ),
                  const Divider(height: 1),
                ],
                MoreMenuItemWidget(
                  TbMainNavigationItem(
                    title: S.of(context).logout,
                    icon: Icons.logout,
                    path: '',
                  ),
                  showTrailing: false,
                  color: AppColors.textError,
                  onTap: () => ref.read(loginProvider.notifier).logout(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const MorePageFooter(),
        ],
      ),
    );
  }
}
