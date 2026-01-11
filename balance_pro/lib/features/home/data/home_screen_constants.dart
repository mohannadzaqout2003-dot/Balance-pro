import 'package:flutter/material.dart';

/// Constants used throughout the HomeScreen
class HomeScreenConstants {
  HomeScreenConstants._();

  // Banner Auto-scroll
  static const Duration bannerScrollInterval = Duration(seconds: 5);
  static const Duration bannerAnimationDuration = Duration(milliseconds: 450);
  static const Curve bannerAnimationCurve = Curves.easeOut;
  static const double bannerViewportFraction = 0.92;
  static const int bannerMaxPageIndex = 5000;

  // Animation Durations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 250);
  static const Duration dotsAnimationDuration = Duration(milliseconds: 200);

  // Border Radius
  static const double defaultBorderRadius = 20.0;
  static const double panelTopBorderRadius = 32.0;
  static const double sheetBorderRadius = 24.0;

  // Spacing
  static const double defaultHorizontalPadding = 16.0;
  static const double defaultVerticalPadding = 12.0;
  static const double panelHorizontalPadding = 20.0;
  static const double panelTopPadding = 20.0;
  static const double panelBottomPadding = 24.0;

  // Sizes
  static const double avatarRadius = 22.0;
  static const double quickActionButtonHeight = 82.0;
  static const double quickSendAvatarHeight = 78.0;
  static const double bannerHeight = 112.0;
  static const double maxContentWidth = 680.0;

  // Sheet Sizes
  static const double draggableSheetInitialSize = 0.65;
  static const double draggableSheetMinSize = 0.4;
  static const double draggableSheetMaxSize = 0.92;

  // Transaction Display
  static const int maxRecentTransactions = 5;
  static const int maxBannerDots = 7;

  // Quick Action IDs
  static const String quickActionSendId = 'qa1';
  static const String quickActionRequestId = 'qa2';
  static const String quickActionTopUpId = 'qa3';
  static const String quickActionScanId = 'qa4';

  // Default Quick Actions
  static const List<Map<String, String>> defaultQuickActions = [
    {'id': quickActionSendId, 'label': 'Send', 'icon': 'send'},
    {'id': quickActionRequestId, 'label': 'Request', 'icon': 'request'},
    {'id': quickActionTopUpId, 'label': 'Top up', 'icon': 'topup'},
    {'id': quickActionScanId, 'label': 'Scan', 'icon': 'scan'},
  ];

  // Payment Methods
  static const List<String> paymentMethods = [
    'Credit Card',
    'Bank Transfer',
    'PayPal',
  ];
}
