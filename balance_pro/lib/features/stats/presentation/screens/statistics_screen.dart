import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../auth/state/auth_provider.dart';
import '../widgets/stats_bar.dart';
import '../../../../core/theme/theme_x.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  int _selectedType = 0; // 0 = Income, 1 = Expenses
  int _selectedPeriodIndex = 1; // 1W
  int _selectedMonthIndex = 3; // Apr

  final List<String> _periods = ['1D', '1W', '4M', '8M', 'All'];
  final List<String> _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];

  late List<List<double>> _incomeSets;
  late List<List<double>> _expenseSets;

  late List<double> _incomeData;
  late List<double> _expenseData;

  final List<_StatTransaction> _transactions = const [
    _StatTransaction(
      title: 'Salary Payment',
      subtitle: 'Apr 24, 2023',
      amount: 2500,
      isIncome: true,
    ),
    _StatTransaction(
      title: 'Online Purchase',
      subtitle: 'Apr 23, 2023',
      amount: 120,
      isIncome: false,
    ),
    _StatTransaction(
      title: 'Restaurant',
      subtitle: 'Apr 22, 2023',
      amount: 60,
      isIncome: false,
    ),
    _StatTransaction(
      title: 'Freelance Project',
      subtitle: 'Apr 20, 2023',
      amount: 450,
      isIncome: true,
    ),
  ];

  @override
  void initState() {
    super.initState();

    _incomeSets = [
      [5, 8, 12, 9, 7, 11], // 1D
      [10, 18, 32, 45, 28, 36], // 1W
      [15, 22, 30, 40, 32, 38], // 4M
      [8, 16, 24, 28, 20, 26], // 8M
      [20, 25, 35, 45, 40, 48], // All
    ];

    _expenseSets = [
      [3, 6, 9, 5, 4, 7], // 1D
      [6, 12, 25, 30, 20, 24], // 1W
      [10, 14, 20, 24, 18, 21], // 4M
      [5, 10, 15, 18, 13, 17], // 8M
      [12, 18, 26, 30, 24, 29], // All
    ];

    _incomeData = _incomeSets[_selectedPeriodIndex];
    _expenseData = _expenseSets[_selectedPeriodIndex];
  }

  void _onPeriodChanged(int index) {
    setState(() {
      _selectedPeriodIndex = index;
      _incomeData = _incomeSets[index];
      _expenseData = _expenseSets[index];

      if (_selectedMonthIndex >= _months.length) {
        _selectedMonthIndex = _months.length - 1;
      }
    });
  }

  void _openMonthPicker() {
    final c = context.c;

    showModalBottomSheet(
      context: context,
      backgroundColor: c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Select month',
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w600,
                  color: c.textPrimary,
                ),
              ),
              SizedBox(height: 12.h),
              ListView.separated(
                shrinkWrap: true,
                itemCount: _months.length,
                separatorBuilder: (_, _) =>
                    Divider(height: 1.h, color: c.divider),
                itemBuilder: (context, index) {
                  final selected = index == _selectedMonthIndex;
                  return ListTile(
                    title: Text(
                      '${_months[index]} 2023',
                      style: TextStyle(
                        color: selected ? c.primary : c.textPrimary,
                        fontSize: 14.sp,
                      ),
                    ),
                    onTap: () {
                      setState(() => _selectedMonthIndex = index);
                      Navigator.of(ctx).pop();
                    },
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _openTransactionDetails(_StatTransaction tx) {
    final c = context.c;

    showModalBottomSheet(
      context: context,
      backgroundColor: c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (ctx) {
        final color = tx.isIncome ? c.success : c.error;
        final sign = tx.isIncome ? '+' : '-';

        return Padding(
          padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  margin: EdgeInsets.only(bottom: 16.h),
                  decoration: BoxDecoration(
                    color: c.divider,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              Text(
                tx.title,
                style: TextStyle(
                  color: c.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                tx.subtitle,
                style: TextStyle(color: c.textSecondary, fontSize: 13.sp),
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Text(
                    '$sign\$${tx.amount.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: color,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Text(
                      tx.isIncome ? 'Income' : 'Expense',
                      style: TextStyle(color: color, fontSize: 12.sp),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: c.primary,
                    side: BorderSide(color: c.border),
                  ),
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;

    final auth = Provider.of<AuthProvider>(context);
    final user = auth.currentUser;

    final isIncome = _selectedType == 0;
    final data = isIncome ? _incomeData : _expenseData;
    final maxVal = data.reduce((a, b) => a > b ? a : b);
    final selectedValue = data[_selectedMonthIndex];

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
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTopBar(),
                SizedBox(height: 16.h),
                _buildOverviewCard(user, isIncome),
                SizedBox(height: 18.h),
                _buildTypeSwitcher(),
                SizedBox(height: 18.h),
                _buildPeriodSelector(),
                SizedBox(height: 18.h),
                _buildChart(data, maxVal, selectedValue),
                SizedBox(height: 18.h),
                Text(
                  'Transactions',
                  style: TextStyle(
                    color: c.textPrimary,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.h),
                Expanded(child: _buildTransactionsList()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    final c = context.c;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            if (Navigator.of(context).canPop()) Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: c.icon, size: 18),
        ),
        Text(
          'Analytics',
          style: TextStyle(
            color: c.textPrimary,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        IconButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          icon: Icon(Icons.tune_rounded, color: c.icon, size: 20),
        ),
      ],
    );
  }

  Widget _buildOverviewCard(user, bool isIncome) {
    final c = context.c;

    final balance = (user?.balance ?? 150).toDouble();
    final trendColor = isIncome ? c.success : c.error;
    final trendLabel = isIncome
        ? 'higher than last month'
        : 'spent vs last month';
    final trendIcon = isIncome
        ? Icons.trending_up_rounded
        : Icons.trending_down_rounded;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.95, end: 1),
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutBack,
      builder: (context, value, child) =>
          Transform.scale(scale: value, child: child),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: c.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                Theme.of(context).brightness == Brightness.dark ? 0.45 : 0.08,
              ),
              blurRadius: 28,
              offset: const Offset(0, 16),
              spreadRadius: -12,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total balance',
                      style: TextStyle(color: c.textSecondary, fontSize: 12.sp),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '\$${balance.toStringAsFixed(0)}',
                      style: TextStyle(
                        color: c.textPrimary,
                        fontSize: 26.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: c.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(30.r),
                    border: Border.all(color: c.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(trendIcon, size: 18.sp, color: trendColor),
                      SizedBox(width: 6.w),
                      Text(
                        isIncome ? '+12.4%' : '-5.8%',
                        style: TextStyle(
                          color: c.textPrimary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Icon(Icons.circle, size: 8.sp, color: c.success),
                SizedBox(width: 4.w),
                Text(
                  'Income',
                  style: TextStyle(color: c.textSecondary, fontSize: 11.sp),
                ),
                SizedBox(width: 12.w),
                Icon(Icons.circle, size: 8.sp, color: c.error),
                SizedBox(width: 4.w),
                Text(
                  'Expenses',
                  style: TextStyle(color: c.textSecondary, fontSize: 11.sp),
                ),
                const Spacer(),
                Text(
                  trendLabel,
                  style: TextStyle(color: c.textSecondary, fontSize: 11.sp),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeSwitcher() {
    final c = context.c;

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(40.r),
        border: Border.all(color: c.border),
      ),
      child: Row(
        children: [_buildTypeChip('Income', 0), _buildTypeChip('Expenses', 1)],
      ),
    );
  }

  Widget _buildPeriodSelector() {
    final c = context.c;

    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(_periods.length, (index) {
                final selected = index == _selectedPeriodIndex;
                return Padding(
                  padding: EdgeInsets.only(right: 6.w),
                  child: ChoiceChip(
                    label: Text(
                      _periods[index],
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w500,
                        color: selected ? c.background : c.textSecondary,
                      ),
                    ),
                    selected: selected,
                    selectedColor: c.primary,
                    backgroundColor: c.surface,
                    side: BorderSide(color: c.border),
                    onSelected: (_) => _onPeriodChanged(index),
                  ),
                );
              }),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        GestureDetector(
          onTap: _openMonthPicker,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: c.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.calendar_today_outlined, size: 14, color: c.icon),
                SizedBox(width: 6.w),
                Text(
                  '${_months[_selectedMonthIndex]} 2023',
                  style: TextStyle(color: c.textSecondary, fontSize: 12.sp),
                ),
                SizedBox(width: 4.w),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 16,
                  color: c.icon,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChart(List<double> data, double maxVal, double selectedValue) {
    final c = context.c;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.9, end: 1),
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) =>
          Transform.scale(scale: value, child: child),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [c.primary, c.secondary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Container(
          padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 4.h),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: c.border),
          ),
          height: 220.h,
          child: Column(
            children: [
              SizedBox(height: 8.h),
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: c.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(18.r),
                    border: Border.all(color: c.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '\$',
                        style: TextStyle(
                          color: c.textSecondary,
                          fontSize: 11.sp,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        selectedValue.toStringAsFixed(0),
                        style: TextStyle(
                          color: c.textPrimary,
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(_months.length, (index) {
                    return StatsBar(
                      value: data[index],
                      maxValue: maxVal,
                      label: _months[index],
                      isSelected: index == _selectedMonthIndex,
                      onTap: () => setState(() => _selectedMonthIndex = index),
                    );
                  }),
                ),
              ),
              SizedBox(height: 6.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeChip(String text, int index) {
    final c = context.c;

    final bool selected = _selectedType == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedType = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: selected ? c.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(40.r),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                index == 0
                    ? Icons.south_west_rounded
                    : Icons.north_east_rounded,
                size: 16.sp,
                color: selected ? c.background : c.icon,
              ),
              SizedBox(width: 6.w),
              Text(
                text,
                style: TextStyle(
                  color: selected ? c.background : c.textSecondary,
                  fontWeight: FontWeight.w600,
                  fontSize: 13.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTransactionsList() {
    final c = context.c;

    return ListView.separated(
      itemCount: _transactions.length,
      separatorBuilder: (_, _) => SizedBox(height: 8.h),
      itemBuilder: (context, index) {
        final tx = _transactions[index];
        final isPlus = tx.isIncome;
        final color = isPlus ? c.success : c.error;
        final sign = isPlus ? '+' : '-';

        return InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: () => _openTransactionDetails(tx),
          child: Ink(
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: c.border),
            ),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 4.h,
              ),
              leading: CircleAvatar(
                backgroundColor: c.primary.withOpacity(0.12),
                child: Icon(
                  isPlus
                      ? Icons.arrow_downward_rounded
                      : Icons.arrow_upward_rounded,
                  color: color,
                ),
              ),
              title: Text(
                tx.title,
                style: TextStyle(color: c.textPrimary, fontSize: 14.sp),
              ),
              subtitle: Text(
                tx.subtitle,
                style: TextStyle(color: c.textSecondary, fontSize: 12.sp),
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$sign\$${tx.amount.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    isPlus ? 'Income' : 'Expense',
                    style: TextStyle(color: c.textSecondary, fontSize: 10.sp),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StatTransaction {
  final String title;
  final String subtitle;
  final double amount;
  final bool isIncome;

  const _StatTransaction({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isIncome,
  });
}
