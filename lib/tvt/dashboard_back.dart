// New in Tanuvintech: the phone's Back button inside a dashboard.
import 'package:flutter/widgets.dart';

/// Sends the phone's Back button to [onBack] while [child] is on screen.
///
/// [onBack] returns true if it handled the press. If it returns false, the
/// normal navigation handles it.
class DashboardBackHandler extends StatelessWidget {
  const DashboardBackHandler({
    super.key,
    required this.onBack,
    required this.child,
  });

  final Future<bool> Function() onBack;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BackButtonListener(
      onBackButtonPressed: () async {
        // Another page or a dialog is on top: Back belongs to that. The page
        // may be inside another navigator, so check every level.
        var covered = false;
        for (var route = ModalRoute.of(context); route != null;) {
          covered = covered || !route.isCurrent;
          final navigator = route.navigator;
          route = navigator == null ? null : ModalRoute.of(navigator.context);
        }
        return covered ? false : onBack();
      },
      child: child,
    );
  }
}
