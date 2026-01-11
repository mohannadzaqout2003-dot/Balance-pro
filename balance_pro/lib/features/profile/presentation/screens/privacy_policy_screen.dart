import 'package:balance_pro/core/localization/string_x.dart';
import 'package:balance_pro/core/theme/theme_x.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = context.s;

    return Scaffold(
      backgroundColor: c.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          s.tr('privacy_policy'),
          style: TextStyle(color: c.textPrimary, fontWeight: FontWeight.w700),
        ),
        iconTheme: IconThemeData(color: c.icon),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
        children: [
          _Block(
            title: s.tr('privacy_intro_title'),
            body: s.tr('privacy_intro_body'),
          ),
          SizedBox(height: 12.h),
          _Block(
            title: s.tr('privacy_data_title'),
            body: s.tr('privacy_data_body'),
          ),
          SizedBox(height: 12.h),
          _Block(
            title: s.tr('privacy_security_title'),
            body: s.tr('privacy_security_body'),
          ),
          SizedBox(height: 12.h),
          _Block(
            title: s.tr('privacy_rights_title'),
            body: s.tr('privacy_rights_body'),
          ),
          SizedBox(height: 12.h),
          _Block(
            title: s.tr('privacy_contact_title'),
            body: s.tr('privacy_contact_body'),
          ),
        ],
      ),
    );
  }
}

class _Block extends StatelessWidget {
  final String title;
  final String body;

  const _Block({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    final c = context.c;

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: c.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: c.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            body,
            style: TextStyle(color: c.textSecondary, fontSize: 12.8.sp, height: 1.5),
          ),
        ],
      ),
    );
  }
}
