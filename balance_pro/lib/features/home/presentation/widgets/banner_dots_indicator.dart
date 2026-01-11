import 'package:balance_pro/features/home/data/home_screen_constants.dart';
import 'package:balance_pro/core/theme/theme_x.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BannerDotsIndicator extends StatelessWidget {
  final int count;
  final int currentIndex;

  const BannerDotsIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.c;

    final safeCount = count <= 0 ? 1 : count;
    final displayCount = safeCount.clamp(1, HomeScreenConstants.maxBannerDots);
    final displayIndex = currentIndex % safeCount;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(displayCount, (i) {
        final isActive = i == displayIndex;

        return AnimatedContainer(
          duration: HomeScreenConstants.dotsAnimationDuration,
          margin: EdgeInsets.symmetric(horizontal: 3.w),
          height: 6.h,
          width: isActive ? 18.w : 6.w,
          decoration: BoxDecoration(
            color: isActive ? c.primary : c.border.withOpacity(0.7),
            borderRadius: BorderRadius.circular(20.r),
          ),
        );
      }),
    );
  }
}
