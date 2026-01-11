import 'package:balance_pro/shared/state/nav_provider.dart';
import 'package:balance_pro/features/home/presentation/screens/home_screen.dart';
import 'package:balance_pro/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:balance_pro/features/profile/presentation/screens/profile_screen.dart';
import 'package:balance_pro/features/stats/presentation/screens/statistics_screen.dart';
import 'package:balance_pro/core/theme/theme_x.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class BottomPage extends StatefulWidget {
  const BottomPage({super.key});

  @override
  State<BottomPage> createState() => _BottomPageState();
}

class _BottomPageState extends State<BottomPage> {
  late final PageController _pageController;

  final _pages = const [
    HomeScreen(),
    StatisticsScreen(),
    NotificationsScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTap(int index) {
    final nav = context.read<NavProvider>();
    if (nav.index == index) return;

    nav.updateIndex(index);

    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavProvider>();
    final c = context.c;

    return Scaffold(
      backgroundColor: c.background,
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: _pages,
      ),
      bottomNavigationBar: _AnimatedBottomBar(
        currentIndex: nav.index,
        onTap: _onTap,
      ),
    );
  }
}

class _AnimatedBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _AnimatedBottomBar({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final items = <_NavItem>[
      _NavItem(icon: Icons.dashboard_rounded, label: 'Home'),
      _NavItem(icon: Icons.bar_chart_rounded, label: 'Stats'),
      _NavItem(icon: Icons.notifications_rounded, label: 'Alerts'),
      _NavItem(icon: Icons.person_rounded, label: 'Profile'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(top: BorderSide(color: c.border)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.22 : 0.08),
            blurRadius: 14,
            offset: const Offset(0, -6),
            spreadRadius: -10,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        minimum: EdgeInsets.only(bottom: 6.h),
        child: SizedBox(
          height: 84.h,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final itemW = w / items.length;

              return Stack(
                children: [
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 420),
                    curve: Curves.easeOutCubic,
                    left: currentIndex * itemW + (itemW * 0.28),
                    bottom: 10.h,
                    child: Container(
                      width: itemW * 0.44,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: c.primary,
                        borderRadius: BorderRadius.circular(999),
                        boxShadow: [
                          BoxShadow(
                            color: c.primary.withOpacity(isDark ? 0.40 : 0.28),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                            spreadRadius: -10,
                          ),
                        ],
                      ),
                    ),
                  ),

                  Row(
                    children: List.generate(items.length, (i) {
                      final selected = i == currentIndex;
                      return Expanded(
                        child: _NavButton(
                          item: items[i],
                          selected: selected,
                          onTap: () => onTap(i),
                        ),
                      );
                    }),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatefulWidget {
  final _NavItem item;
  final bool selected;
  final VoidCallback onTap;

  const _NavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<_NavButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bubbleColor = widget.selected
        ? c.primary.withOpacity(isDark ? 0.18 : 0.14)
        : Colors.transparent;

    final bubbleBorder = widget.selected
        ? c.primary.withOpacity(isDark ? 0.35 : 0.22)
        : Colors.transparent;

    final glow = widget.selected ? (isDark ? 0.35 : 0.25) : 0.0;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _down = true),
      onTapUp: (_) => setState(() => _down = false),
      onTapCancel: () => setState(() => _down = false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        scale: _down ? 0.96 : 1.0,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 6.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutCubic,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: bubbleColor,
                  borderRadius: BorderRadius.circular(18.r),
                  border: Border.all(color: bubbleBorder),
                  boxShadow: [
                    if (widget.selected)
                      BoxShadow(
                        color: c.primary.withOpacity(glow),
                        blurRadius: 22,
                        offset: const Offset(0, 10),
                        spreadRadius: -12,
                      ),
                  ],
                ),
                child: AnimatedScale(
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutBack,
                  scale: widget.selected ? 1.12 : 1.0,
                  child: Icon(
                    widget.item.icon,
                    size: 22.sp,
                    color: widget.selected ? c.primary : c.textSecondary,
                  ),
                ),
              ),

              SizedBox(height: 4.h),

              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: widget.selected
                      ? FontWeight.w800
                      : FontWeight.w600,
                  color: widget.selected ? c.primary : c.textSecondary,
                ),
                child: Text(widget.item.label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}
