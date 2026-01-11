import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/theme_x.dart';

class StatsBar extends StatelessWidget {
  final double value;
  final double maxValue;
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  const StatsBar({
    super.key,
    required this.value,
    required this.maxValue,
    required this.label,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.c;

    final double rawFactor = maxValue == 0 ? 0 : (value / maxValue);
    final double factor = rawFactor.clamp(0.0, 1.0);

    // selected: primary / unselected: primary with opacity
    final barColor = isSelected ? c.primary : c.primary.withOpacity(0.25);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (isSelected)
            Padding(
              padding: EdgeInsets.only(bottom: 4.h),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: c.border),
                ),
                child: Text(
                  value.toStringAsFixed(0),
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          Expanded(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: TweenAnimationBuilder<double>(
                key: ValueKey('$value-$maxValue-$isSelected'),
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOutCubic,
                tween: Tween<double>(begin: 0, end: factor),
                builder: (context, animatedFactor, _) {
                  return FractionallySizedBox(
                    heightFactor: animatedFactor,
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: 18.w,
                      decoration: BoxDecoration(
                        color: barColor,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? c.textPrimary : c.textSecondary,
              fontSize: 11.sp,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
