import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:balance_pro/shared/widgets/shimmer.dart';

class TransactionSkeletonTile extends StatelessWidget {
  const TransactionSkeletonTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.r),
          color: Colors.transparent,
        ),
        child: Row(
          children: [
            SkeletonBox(
              height: 44.w,
              width: 44.w,
              borderRadius: BorderRadius.circular(14.r),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SkeletonBox(
                    height: 12.h,
                    width: 180.w,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  SizedBox(height: 8.h),
                  SkeletonBox(
                    height: 10.h,
                    width: 120.w,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            SkeletonBox(
              height: 12.h,
              width: 60.w,
              borderRadius: BorderRadius.circular(10.r),
            ),
          ],
        ),
      ),
    );
  }
}
