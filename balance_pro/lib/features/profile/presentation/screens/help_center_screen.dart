import 'package:balance_pro/core/localization/string_x.dart';
import 'package:balance_pro/core/theme/theme_x.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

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
          s.tr('help_center'),
          style: TextStyle(color: c.textPrimary, fontWeight: FontWeight.w700),
        ),
        iconTheme: IconThemeData(color: c.icon),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
        children: [
          _SectionCard(
            title: s.tr('help_center_faq_title'),
            children: [
              _FaqTile(
                q: s.tr('help_q1'),
                a: s.tr('help_a1'),
              ),
              _FaqTile(
                q: s.tr('help_q2'),
                a: s.tr('help_a2'),
              ),
              _FaqTile(
                q: s.tr('help_q3'),
                a: s.tr('help_a3'),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          _SectionCard(
            title: s.tr('help_center_contact_title'),
            children: [
              _InfoRow(label: s.tr('contact_email'), value: 'support@balancepro.app'),
              SizedBox(height: 8.h),
              _InfoRow(label: s.tr('contact_hours'), value: s.tr('contact_hours_value')),
              SizedBox(height: 8.h),
              _InfoRow(label: s.tr('contact_note'), value: s.tr('contact_note_value')),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SectionCard({required this.title, required this.children});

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
          SizedBox(height: 10.h),
          ...children,
        ],
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  final String q;
  final String a;

  const _FaqTile({required this.q, required this.a});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      decoration: BoxDecoration(
        color: c.background,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: c.border.withOpacity(0.6)),
      ),
      child: ExpansionTile(
        collapsedIconColor: c.textSecondary,
        iconColor: c.textSecondary,
        title: Text(
          q,
          style: TextStyle(color: c.textPrimary, fontWeight: FontWeight.w600, fontSize: 13.sp),
        ),
        childrenPadding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 12.h),
        children: [
          Text(
            a,
            style: TextStyle(color: c.textSecondary, fontSize: 12.5.sp, height: 1.4),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120.w,
          child: Text(label, style: TextStyle(color: c.textSecondary, fontSize: 12.sp)),
        ),
        Expanded(
          child: Text(value, style: TextStyle(color: c.textPrimary, fontSize: 12.5.sp, height: 1.3)),
        ),
      ],
    );
  }
}
