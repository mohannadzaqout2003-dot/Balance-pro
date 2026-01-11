import 'package:balance_pro/core/theme/theme_x.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SkeletonRow extends StatelessWidget {
  final double height;
  final int itemCount;

  const SkeletonRow({
    super.key,
    required this.height,
    this.itemCount = 4,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final base = isDark
        ? c.border.withOpacity(0.35)
        : c.border.withOpacity(0.65);

    final highlight = isDark
        ? c.surface.withOpacity(0.65)
        : c.surface.withOpacity(0.9);

    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: itemCount,
        separatorBuilder: (_, _) => SizedBox(width: 12.w),
        itemBuilder: (_, _) {
          return Container(
            width: 70.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999.r),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [base, highlight, base],
              ),
              border: Border.all(color: c.border),
            ),
          );
        },
      ),
    );
  }
}
