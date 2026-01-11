import 'package:balance_pro/features/transactions/presentation/widgets/transaction_skelton_titlee.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionsSkeletonList extends StatelessWidget {
  final int count;
  const TransactionsSkeletonList({super.key, this.count = 5});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: count,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, _) => SizedBox(height: 10.h),
      itemBuilder: (_, __) => const TransactionSkeletonTile(),
    );
  }
}
