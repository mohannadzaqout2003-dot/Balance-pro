import 'package:balance_pro/core/theme/theme_x.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/home_screen_constants.dart';
import '../../../transactions/presentation/widgets/transaction_title_data.dart';

/// A draggable bottom sheet displaying all transactions
class AllTransactionsSheet extends StatelessWidget {
  final List<TransactionTile> transactionTiles;

  const AllTransactionsSheet({
    super.key,
    required this.transactionTiles,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.c;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: HomeScreenConstants.draggableSheetInitialSize,
      minChildSize: HomeScreenConstants.draggableSheetMinSize,
      maxChildSize: HomeScreenConstants.draggableSheetMaxSize,
      builder: (_, controller) {
        return Padding(
          padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 18.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: c.border.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'All transactions',
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 12.h),
              Expanded(
                child: ListView.separated(
                  controller: controller,
                  itemCount: transactionTiles.length,
                  separatorBuilder: (_, __) => SizedBox(height: 8.h),
                  itemBuilder: (_, index) => transactionTiles[index],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
