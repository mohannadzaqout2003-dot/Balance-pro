import 'package:balance_pro/core/localization/string_x.dart';
import 'package:balance_pro/features/home/data/home_screen_constants.dart';
import 'package:balance_pro/features/home/state/home_screen_controller.dart';
import 'package:balance_pro/core/models/remote_config_models.dart';
import 'package:balance_pro/features/auth/state/auth_provider.dart';
import 'package:balance_pro/features/transactions/presentation/widgets/transaction_skelton_list.dart';
import 'package:balance_pro/shared/state/animated_number.dart';
import 'package:balance_pro/shared/state/remote_config_provider.dart';
import 'package:balance_pro/features/transactions/state/transaction_provider.dart';
import 'package:balance_pro/core/theme/theme_x.dart';
import 'package:balance_pro/features/home/presentation/widgets/all_transactions_sheet.dart';
import 'package:balance_pro/features/home/presentation/widgets/banner_card.dart';
import 'package:balance_pro/features/home/presentation/widgets/banner_dots_indicator.dart';
import 'package:balance_pro/features/home/presentation/widgets/quick_action_button.dart';
import 'package:balance_pro/features/home/presentation/widgets/quick_send_avatar.dart';
import 'package:balance_pro/features/home/presentation/widgets/request_money_sheet.dart';
import 'package:balance_pro/features/home/presentation/widgets/scan_dialog.dart';
import 'package:balance_pro/features/home/presentation/widgets/skeleton_row.dart';
import 'package:balance_pro/features/home/presentation/widgets/top_up_sheet.dart';
import 'package:balance_pro/features/home/presentation/widgets/send_money_sheet.dart';
import 'package:balance_pro/features/transactions/presentation/widgets/transaction_title_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _initialized = false;
  late final HomeScreenController _controller;

  @override
  void initState() {
    super.initState();
    _controller = HomeScreenController();
    _controller.startBannerAutoScroll();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeProviders();
    });
  }

  void _initializeProviders() {
    final auth = context.read<AuthProvider>();
    final tx = context.read<TransactionProvider>();
    final remote = context.read<RemoteConfigProvider>();

    if (remote.data == null && !remote.loading) remote.load();

    final user = auth.currentUser;
    if (user != null) tx.startListening(user.uid);
  }

  Future<void> _refreshAll() async {
    final auth = context.read<AuthProvider>();
    final tx = context.read<TransactionProvider>();
    final remote = context.read<RemoteConfigProvider>();

    await remote.load();

    final user = auth.currentUser;
    if (user != null) tx.startListening(user.uid);
  }

  String _greetingLocalized() {
    final s = context.s;
    final hour = DateTime.now().hour;
    if (hour < 12) return s.tr('greeting_morning');
    if (hour < 18) return s.tr('greeting_afternoon');
    return s.tr('greeting_evening');
  }

  String _tpl(String key, Map<String, String> vars) {
    var out = context.s.tr(key);
    vars.forEach((k, v) => out = out.replaceAll('@$k', v));
    return out;
  }

  Future<void> _openSendSheet({String? initialName}) async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: context.c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HomeScreenConstants.sheetBorderRadius.r),
        ),
      ),
      builder: (_) => SendMoneySheet(initialName: initialName),
    );

    if (!mounted || result == null) return;

    final name = (result['name'] as String?) ?? '';
    final amount = (result['amount'] as String?) ?? '';
    _showSnackBar(_tpl('sent_money', {'amount': amount, 'name': name}));
  }

  Future<void> _openRequestSheet() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: context.c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HomeScreenConstants.sheetBorderRadius.r),
        ),
      ),
      builder: (_) => const RequestMoneySheet(),
    );

    if (!mounted || result == null) return;

    final name = (result['name'] as String?) ?? '';
    final amount = (result['amount'] as String?) ?? '';
    _showSnackBar(_tpl('request_sent', {'amount': amount, 'name': name}));
  }

  Future<void> _openTopUpSheet() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: context.c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HomeScreenConstants.sheetBorderRadius.r),
        ),
      ),
      builder: (_) => const TopUpSheet(),
    );

    if (!mounted || result == null) return;

    final amount = (result['amount'] as String?) ?? '';
    final method = (result['method'] as String?) ?? '';
    _showSnackBar(_tpl('top_up_done', {'amount': amount, 'method': method}));
  }

  void _openScanDialog() {
    showDialog(context: context, builder: (_) => const ScanDialog());
  }

  void _openAllTransactionsSheet(List<TransactionTile> tiles) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HomeScreenConstants.sheetBorderRadius.r),
        ),
      ),
      builder: (_) => AllTransactionsSheet(transactionTiles: tiles),
    );
  }

  void _handleQuickAction(QuickActionItem action) {
    final s = context.s;
    switch (action.id) {
      case HomeScreenConstants.quickActionSendId:
        _openSendSheet();
        break;
      case HomeScreenConstants.quickActionRequestId:
        _openRequestSheet();
        break;
      case HomeScreenConstants.quickActionTopUpId:
        _openTopUpSheet();
        break;
      case HomeScreenConstants.quickActionScanId:
        _openScanDialog();
        break;
      default:
        _showSnackBar(action.fallbackMessage ?? s.tr('action_not_available'));
    }
  }

  void _showSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void _handleBannerTap(HomeBanner banner) {
    _showSnackBar(_tpl('open_route', {'route': banner.route}));
  }

  void _onProfileTap() => _showSnackBar(context.s.tr('profile_coming'));
  void _onNotificationsTap() =>
      _showSnackBar(context.s.tr('notifications_coming'));
  void _onSearchTap() => _showSnackBar(context.s.tr('search_coming'));

  @override
  Widget build(BuildContext context) {
    final c = context.c;

    final auth = context.watch<AuthProvider>();
    final tx = context.watch<TransactionProvider>();
    final remote = context.watch<RemoteConfigProvider>();

    final user = auth.currentUser;
    final data = remote.data;

    if (user == null) return _buildSignInPrompt();

    final actions = HomeScreenController.getSafeQuickActions(
      data?.quickActions ?? const [],
    );

    final transactionTiles = tx.transactions
        .map((t) => TransactionTile(tx: t))
        .toList(growable: false);

    return Scaffold(
      backgroundColor: c.background,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [c.background, c.surface],
          ),
        ),
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: _refreshAll,
            color: c.primary,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.symmetric(
                    horizontal: HomeScreenConstants.defaultHorizontalPadding.w,
                    vertical: HomeScreenConstants.defaultVerticalPadding.h,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildHeader(user.name),
                      SizedBox(height: 14.h),
                      _buildBalanceCard(),
                      SizedBox(height: 14.h),
                      _buildInsightsRow(),
                      SizedBox(height: 14.h),
                      _buildBannerSection(remote, data?.banners ?? const []),
                      SizedBox(height: 14.h),
                      _buildQuickActionsGrid(remote, actions),
                      SizedBox(height: 14.h),
                    ]),
                  ),
                ),
                SliverToBoxAdapter(
                  child: _buildMainPanel(
                    remote,
                    data?.quickContacts ?? const [],
                    tx,
                    transactionTiles,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSignInPrompt() {
    final c = context.c;
    final s = context.s;
    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: Center(
          child: Text(
            s.tr('please_sign_in'),
            style: TextStyle(color: c.textPrimary, fontSize: 14.sp),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(String userName) {
    final c = context.c;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _greetingLocalized(),
                style: TextStyle(color: c.textSecondary, fontSize: 13.sp),
              ),
              SizedBox(height: 4.h),
              Text(
                userName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        _headerIconButton(icon: Icons.search_rounded, onTap: _onSearchTap),
        SizedBox(width: 10.w),
        _headerIconButton(
          icon: Icons.notifications_none_rounded,
          onTap: _onNotificationsTap,
          showDot: true,
        ),
        SizedBox(width: 10.w),
        GestureDetector(
          onTap: _onProfileTap,
          child: CircleAvatar(
            radius: 18.r,
            backgroundColor: c.border,
            backgroundImage: const NetworkImage(
              'https://i.pravatar.cc/150?img=3',
            ),
          ),
        ),
      ],
    );
  }

  Widget _headerIconButton({
    required IconData icon,
    required VoidCallback onTap,
    bool showDot = false,
  }) {
    final c = context.c;
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: c.border),
            ),
            child: Icon(icon, color: c.icon, size: 20.sp),
          ),
          if (showDot)
            Positioned(
              right: -1,
              top: -1,
              child: Container(
                width: 10.w,
                height: 10.w,
                decoration: BoxDecoration(
                  color: c.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: c.surface, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBalanceCard() {
    final c = context.c;
    final s = context.s;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(color: c.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.22 : 0.08),
            blurRadius: 24,
            offset: const Offset(0, 16),
            spreadRadius: -10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.tr('available_balance'),
                  style: TextStyle(color: c.textSecondary, fontSize: 12.sp),
                ),
              ),
              TextButton.icon(
                onPressed: _openTopUpSheet,
                icon: Icon(
                  Icons.add_circle_outline,
                  size: 18.sp,
                  color: c.primary,
                ),
                label: Text(
                  s.tr('top_up'),
                  style: TextStyle(color: c.primary, fontSize: 12.sp),
                ),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 8.h,
                  ),
                  foregroundColor: c.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: 6.h),
          AnimatedNumber(
            value: 12480.90, 
            prefix: '\$',
            fractionDigits: 2,
            duration: const Duration(milliseconds: 1100),
            curve: Curves.easeOutExpo,
            style: TextStyle(
              color: c.textPrimary,
              fontSize: 28.sp,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.2,
            ),
          ),

          SizedBox(height: 10.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _miniPill(
                icon: Icons.trending_up_rounded,
                label: '+\$530 ${s.tr('this_week')}',
                color: c.success,
              ),
              SizedBox(width: 10.w),
              _miniPill(
                icon: Icons.trending_down_rounded,
                label: '-\$320 ${s.tr('spending')}',
                color: c.error,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(14.r),
                  onTap: () => _openSendSheet(),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: c.primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(color: c.primary.withOpacity(0.25)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.send_rounded, size: 16.sp, color: c.primary),
                        SizedBox(width: 6.w),
                        Expanded(
                          child: Text(
                            s.tr('transfer'),
                            maxLines: 1,
                            style: TextStyle(
                              overflow: TextOverflow.ellipsis,
                              color: c.primary,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniPill({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    final c = context.c;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: color.withOpacity(0.18)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16.sp, color: color),
          SizedBox(width: 6.w),
          Text(
            label,
            style: TextStyle(color: c.textPrimary, fontSize: 11.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildInsightsRow() {
    final s = context.s;
    return Row(
      children: [
        Expanded(
          child: _insightCard(
            title: s.tr('spending'),
            value: '\$1,240',
            subtitle: s.tr('this_month'),
            icon: Icons.pie_chart_rounded,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: _insightCard(
            title: s.tr('savings'),
            value: '\$320',
            subtitle: s.tr('this_week'),
            icon: Icons.savings_rounded,
          ),
        ),
      ],
    );
  }

  Widget _insightCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
  }) {
    final c = context.c;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: c.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: c.primary.withOpacity(0.10),
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: c.primary.withOpacity(0.20)),
            ),
            child: Icon(icon, color: c.primary, size: 20.sp),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(color: c.textSecondary, fontSize: 11.sp),
                ),
                SizedBox(height: 2.h),
                Text(
                  value,
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  subtitle,
                  style: TextStyle(color: c.textSecondary, fontSize: 11.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBannerSection(
    RemoteConfigProvider remote,
    List<HomeBanner> banners,
  ) {
    final c = context.c;
    final s = context.s;

    return AnimatedSwitcher(
      duration: HomeScreenConstants.defaultAnimationDuration,
      child: remote.loading && banners.isEmpty
          ? Padding(
              key: const ValueKey('banner_loading'),
              padding: EdgeInsets.symmetric(vertical: 6.h),
              child: LinearProgressIndicator(color: c.primary),
            )
          : remote.error != null && banners.isEmpty
          ? Padding(
              key: const ValueKey('banner_error'),
              padding: EdgeInsets.symmetric(vertical: 6.h),
              child: Text(
                s.tr('remote_unavailable'),
                style: TextStyle(color: c.textSecondary, fontSize: 12.sp),
              ),
            )
          : banners.isNotEmpty
          ? Column(
              key: const ValueKey('banner_ok'),
              children: [
                SizedBox(
                  height: HomeScreenConstants.bannerHeight.h,
                  child: PageView.builder(
                    controller: _controller.bannerController,
                    onPageChanged: (index) {
                      setState(() => _controller.updateBannerIndex(index));
                    },
                    itemBuilder: (context, index) {
                      final banner = banners[index % banners.length];
                      return BannerCard(
                        banner: banner,
                        onTap: () => _handleBannerTap(banner),
                      );
                    },
                  ),
                ),
                SizedBox(height: 8.h),
                BannerDotsIndicator(
                  count: banners.length,
                  currentIndex: _controller.bannerIndex,
                ),
              ],
            )
          : const SizedBox.shrink(),
    );
  }

  Widget _buildQuickActionsGrid(
    RemoteConfigProvider remote,
    List<QuickActionItem> actions,
  ) {
    final c = context.c;
    final s = context.s;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                s.tr('quick_actions'),
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              remote.loading ? s.tr('syncing') : s.tr('shortcuts'),
              style: TextStyle(color: c.textSecondary, fontSize: 13.sp),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        GridView.builder(
          itemCount: actions.length.clamp(0, 6),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12.h,
            crossAxisSpacing: 12.w,
            childAspectRatio: 1.05,
          ),
          itemBuilder: (_, index) {
            final action = actions[index];
            return QuickActionButton(
              icon: HomeScreenController.getIconFromKey(action.icon),
              label: action.label, // label جاي من remote config
              onTap: () => _handleQuickAction(action),
            );
          },
        ),
      ],
    );
  }

  Widget _buildMainPanel(
    RemoteConfigProvider remote,
    List<QuickContactItem> contacts,
    TransactionProvider tx,
    List<TransactionTile> transactionTiles,
  ) {
    final c = context.c;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(HomeScreenConstants.panelTopBorderRadius.r),
          topRight: Radius.circular(HomeScreenConstants.panelTopBorderRadius.r),
        ),
        border: Border.all(color: c.border),
      ),
      padding: EdgeInsets.fromLTRB(
        HomeScreenConstants.panelHorizontalPadding.w,
        HomeScreenConstants.panelTopPadding.h,
        HomeScreenConstants.panelHorizontalPadding.w,
        HomeScreenConstants.panelBottomPadding.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildQuickSendSection(remote, contacts),
          SizedBox(height: 20.h),
          _buildTransactionsSection(tx, transactionTiles),
        ],
      ),
    );
  }

  Widget _buildQuickSendSection(
    RemoteConfigProvider remote,
    List<QuickContactItem> contacts,
  ) {
    final c = context.c;
    final s = context.s;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                s.tr('quick_send'),
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              contacts.isEmpty ? '' : s.tr('tap_contact'),
              style: TextStyle(color: c.textSecondary, fontSize: 13.sp),
            ),
          ],
        ),
        SizedBox(height: 14.h),
        if (remote.loading && contacts.isEmpty)
          SkeletonRow(height: 60.h)
        else if (contacts.isEmpty)
          Text(
            s.tr('no_contacts'),
            style: TextStyle(color: c.textSecondary, fontSize: 13.sp),
          )
        else
          SizedBox(
            height: HomeScreenConstants.quickSendAvatarHeight.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: contacts.length,
              itemBuilder: (_, index) {
                final contact = contacts[index];
                return QuickSendAvatar(
                  name: contact.name,
                  imageUrl: contact.imageUrl,
                  onTap: () => _openSendSheet(initialName: contact.name),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildTransactionsSection(
    TransactionProvider tx,
    List<TransactionTile> transactionTiles,
  ) {
    final c = context.c;
    final s = context.s;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                s.tr('recent_transactions'),
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            TextButton(
              onPressed: transactionTiles.isEmpty
                  ? null
                  : () => _openAllTransactionsSheet(transactionTiles),
              child: Text(
                s.tr('see_all'),
                style: TextStyle(color: c.primary, fontSize: 13.sp),
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        _buildTransactionsList(tx, transactionTiles),
      ],
    );
  }

  Widget _buildTransactionsList(
    TransactionProvider tx,
    List<TransactionTile> transactionTiles,
  ) {
    final c = context.c;
    final s = context.s;

    return AnimatedSwitcher(
      duration: HomeScreenConstants.defaultAnimationDuration,
      child: tx.isLoading
          ? Padding(
              key: const ValueKey('tx_loading'),
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: const TransactionsSkeletonList(count: 5),
            )
          : tx.errorMessage != null
          ? Padding(
              key: const ValueKey('tx_error'),
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Text(tx.errorMessage!, style: TextStyle(color: c.error)),
            )
          : transactionTiles.isEmpty
          ? Padding(
              key: const ValueKey('tx_empty'),
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.tr('no_transactions'),
                    style: TextStyle(color: c.textSecondary, fontSize: 13.sp),
                  ),
                  SizedBox(height: 10.h),
                  OutlinedButton(
                    onPressed: _openTopUpSheet,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: c.primary,
                      side: BorderSide(color: c.border),
                    ),
                    child: Text(s.tr('make_top_up')),
                  ),
                ],
              ),
            )
          : ListView.separated(
              key: const ValueKey('tx_list'),
              itemCount:
                  tx.transactions.length >
                      HomeScreenConstants.maxRecentTransactions
                  ? HomeScreenConstants.maxRecentTransactions
                  : tx.transactions.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              separatorBuilder: (_, __) => SizedBox(height: 10.h),
              itemBuilder: (_, index) => transactionTiles[index],
            ),
    );
  }
}
