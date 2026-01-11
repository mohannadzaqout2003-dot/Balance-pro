import 'package:balance_pro/core/localization/string_x.dart';
import 'package:balance_pro/core/routing/app_start_up.dart';
import 'package:balance_pro/core/theme/theme_x.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == 2;

  Future<void> _finish() async {
    await AppStartup.setOnboardingDone();
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed('/login');
  }

  void _next() {
    if (_isLast) {
      _finish();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = context.s;

    final pages = [
      _OnbData(
        title: s.tr('onb_1_title'),
        subtitle: s.tr('onb_1_subtitle'),
        imagePath: 'assets/illustrations/onb_1.png',
      ),
      _OnbData(
        title: s.tr('onb_2_title'),
        subtitle: s.tr('onb_2_subtitle'),
        imagePath: 'assets/illustrations/onb_2.png',
      ),
      _OnbData(
        title: s.tr('onb_3_title'),
        subtitle: s.tr('onb_3_subtitle'),
        imagePath: 'assets/illustrations/onb_3.png',
      ),
    ];

    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    s.tr('app_name'),
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  TextButton(
                    onPressed: _finish,
                    child: Text(
                      s.tr('skip'),
                      style: TextStyle(color: c.textSecondary, fontSize: 12.sp),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),

              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: pages.length,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemBuilder: (_, i) => _OnbPage(data: pages[i]),
                ),
              ),

              Row(
                children: [
                  SmoothPageIndicator(
                    controller: _controller,
                    count: pages.length,
                    effect: ExpandingDotsEffect(
                      expansionFactor: 3,
                      dotHeight: 7.h,
                      dotWidth: 7.h,
                      activeDotColor: c.primary,
                      dotColor: c.divider,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 48.h,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: c.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 18.w),
                      ),
                      onPressed: _next,
                      child: Text(_isLast ? s.tr('get_started') : s.tr('next')),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnbData {
  final String title;
  final String subtitle;
  final String imagePath;

  const _OnbData({
    required this.title,
    required this.subtitle,
    required this.imagePath,
  });
}

class _OnbPage extends StatelessWidget {
  final _OnbData data;
  const _OnbPage({required this.data});

  @override
  Widget build(BuildContext context) {
    final c = context.c;

    return Center(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(18.w),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(26.r),
          border: Border.all(color: c.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                Theme.of(context).brightness == Brightness.dark ? 0.35 : 0.08,
              ),
              blurRadius: 30,
              offset: const Offset(0, 14),
              spreadRadius: -10,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 240.w,
              height: 240.w,
              child: Image.asset(data.imagePath, fit: BoxFit.contain),
            ),
            SizedBox(height: 12.h),
            Text(
              data.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: c.textPrimary,
                fontSize: 20.sp,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              data.subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: c.textSecondary,
                fontSize: 13.sp,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
