import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/models/remote_config_models.dart';
import '../data/home_screen_constants.dart';

/// Controller for managing HomeScreen business logic and state
class HomeScreenController {
  final PageController bannerController = PageController(
    viewportFraction: HomeScreenConstants.bannerViewportFraction,
  );

  Timer? _bannerTimer;
  int _bannerIndex = 0;

  int get bannerIndex => _bannerIndex;

  /// Starts automatic banner scrolling
  void startBannerAutoScroll() {
    _bannerTimer?.cancel();
    _bannerTimer = Timer.periodic(
      HomeScreenConstants.bannerScrollInterval,
      (_) {
        if (!bannerController.hasClients) return;

        final next = (bannerController.page ?? 0).round() + 1;

        // Prevent page index from growing too large in long sessions
        if (next > HomeScreenConstants.bannerMaxPageIndex) {
          bannerController.jumpToPage(0);
          return;
        }

        bannerController.animateToPage(
          next,
          duration: HomeScreenConstants.bannerAnimationDuration,
          curve: HomeScreenConstants.bannerAnimationCurve,
        );
      },
    );
  }

  /// Updates the current banner index
  void updateBannerIndex(int index) {
    _bannerIndex = index;
  }

  /// Gets greeting based on current time
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening';
  }

  /// Gets icon data from action key
  static IconData getIconFromKey(String key) {
    switch (key.toLowerCase()) {
      case 'send':
        return Icons.send_rounded;
      case 'request':
        return Icons.download_rounded;
      case 'topup':
        return Icons.account_balance_wallet_rounded;
      case 'scan':
        return Icons.qr_code_scanner_rounded;
      default:
        return Icons.flash_on_rounded;
    }
  }

  /// Gets default quick actions if none are provided
  static List<QuickActionItem> getDefaultQuickActions() {
    return HomeScreenConstants.defaultQuickActions
        .map((action) => QuickActionItem(
              id: action['id']!,
              label: action['label']!,
              icon: action['icon']!,
            ))
        .toList();
  }

  /// Gets safe quick actions (defaults if empty)
  static List<QuickActionItem> getSafeQuickActions(
    List<QuickActionItem> actions,
  ) {
    return actions.isEmpty ? getDefaultQuickActions() : actions;
  }

  /// Disposes resources
  void dispose() {
    _bannerTimer?.cancel();
    bannerController.dispose();
  }
}
