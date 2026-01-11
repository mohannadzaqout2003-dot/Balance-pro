import 'package:balance_pro/core/localization/string_x.dart';
import 'package:balance_pro/core/routing/app_start_up.dart';
import 'package:balance_pro/core/theme/theme_x.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _goNext();
  }

  Future<void> _goNext() async {
    await Future.delayed(const Duration(milliseconds: 2200));
    if (!mounted) return;
    final route = await AppStartup.resolveInitialRoute(context);
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = context.s;

    return Scaffold(
      backgroundColor: c.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    c.background,
                    c.primary.withOpacity(0.08),
                    c.background,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: -90.h,
            left: -70.w,
            child: Container(
              width: 240.w,
              height: 240.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: c.primary.withOpacity(0.12),
              ),
            ),
          ),
          Positioned(
            bottom: -100.h,
            right: -80.w,
            child: Container(
              width: 280.w,
              height: 280.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: c.secondary.withOpacity(0.10),
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 22.w),
                child: Container(
                  padding: EdgeInsets.all(18.w),
                  decoration: BoxDecoration(
                    color: c.surface.withOpacity(
                      Theme.of(context).brightness == Brightness.dark ? 0.65 : 0.95,
                    ),
                    borderRadius: BorderRadius.circular(26.r),
                    border: Border.all(color: c.border),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(
                          Theme.of(context).brightness == Brightness.dark ? 0.35 : 0.10,
                        ),
                        blurRadius: 30,
                        offset: const Offset(0, 14),
                        spreadRadius: -10,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 180.w,
                        height: 180.w,
                        child: Image.asset(
                          'assets/illustrations/splash.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        s.tr('app_name'),
                        style: TextStyle(
                          color: c.textPrimary,
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        s.tr('splash_tagline'),
                        style: TextStyle(
                          color: c.textSecondary,
                          fontSize: 13.sp,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      SizedBox(
                        width: 26.w,
                        height: 26.w,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: c.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
