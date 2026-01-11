import 'package:balance_pro/core/localization/string_x.dart';
import 'package:balance_pro/core/services/external_luncher.dart';
import 'package:balance_pro/core/services/fireebase/firestore_service.dart';
import 'package:balance_pro/core/theme/theme_x.dart';
import 'package:balance_pro/features/auth/presentation/screens/login_screen.dart';
import 'package:balance_pro/features/auth/state/auth_provider.dart';
import 'package:balance_pro/features/profile/presentation/screens/help_center_screen.dart';
import 'package:balance_pro/features/profile/presentation/screens/privacy_policy_screen.dart';
import 'package:balance_pro/shared/state/biometric_provider.dart';
import 'package:balance_pro/shared/state/language_provider.dart';
import 'package:balance_pro/shared/state/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notifications = true;

  // روابط (بدّلها لاحقاً)
  static const String _helpUrl = 'https://example.com/help';
  static const String _privacyUrl = 'https://example.com/privacy';

  void _showSnack(String title) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(title), behavior: SnackBarBehavior.floating),
    );
  }

  String _msg({
    required BuildContext ctx,
    required String en,
    required String ar,
  }) {
    final code = ctx.read<LanguageProvider>().code;
    return code == 'ar' ? ar : en;
  }

  String _maskCard(String raw) {
    final s = raw.trim();
    if (s.isEmpty) return '**** **** **** 0000';
    if (s.contains('*')) return s;

    final digits = s.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return '**** **** **** 0000';
    final last4 = digits.length <= 4
        ? digits
        : digits.substring(digits.length - 4);
    return '**** **** **** $last4';
  }

  Future<void> _signOut() async {
    final auth = context.read<AuthProvider>();
    final s = context.s;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        final c = ctx.c;
        final ss = ctx.s;
        return AlertDialog(
          backgroundColor: c.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          title: Text(
            ss.tr('log_out_title'),
            style: TextStyle(color: c.textPrimary),
          ),
          content: Text(
            ss.tr('log_out_confirm'),
            style: TextStyle(color: c.textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(
                ss.tr('cancel'),
                style: TextStyle(color: c.textSecondary),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: c.primary,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(ss.tr('log_out')),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    await auth.signOut();

    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );

    _showSnack(s.tr('log_out'));
  }

  // ================== Help / Privacy (Real) ==================

  void _openHelpCenterDialog() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const HelpCenterScreen()));
  }

  void _openPrivacyDialog() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()));
  }

  // ================== Edit profile (Real - Firestore) ==================

  void _openEditProfileSheet() {
    final auth = context.read<AuthProvider>();
    final user = auth.currentUser;
    final s = context.s;

    if (user == null) {
      _showSnack(s.tr('please_sign_in'));
      return;
    }

    final nameController = TextEditingController(text: user.name);
    final phoneController = TextEditingController(text: user.phone);
    final addressController = TextEditingController(text: user.address);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (ctx) {
        final c = ctx.c;
        final ss = ctx.s;
        return Padding(
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 16.h,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 16.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  margin: EdgeInsets.only(bottom: 12.h),
                  decoration: BoxDecoration(
                    color: c.divider,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              Text(
                ss.tr('edit_personal_info'),
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: c.textPrimary,
                ),
              ),
              SizedBox(height: 12.h),

              _Input(controller: nameController, label: ss.tr('full_name')),
              SizedBox(height: 10.h),
              _Input(
                controller: phoneController,
                label: ss.tr('phone_number'),
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 10.h),
              _Input(controller: addressController, label: ss.tr('address')),

              SizedBox(height: 16.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: c.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  onPressed: () async {
                    final name = nameController.text.trim();
                    final phone = phoneController.text.trim();
                    final address = addressController.text.trim();

                    if (name.isEmpty) {
                      _showSnack(ss.tr('enter_name'));
                      return;
                    }

                    // loading
                    showDialog(
                      context: ctx,
                      barrierDismissible: false,
                      builder: (_) =>
                          const Center(child: CircularProgressIndicator()),
                    );

                    try {
                      await FirestoreService.instance.updateProfile(
                        uid: user.uid,
                        name: name,
                        phone: phone,
                        address: address,
                      );

                      // تحديث UI عندك (مفروض AuthProvider عندك صار يجلب من فايرستور)
                      await auth.refreshUser();
                    } catch (_) {
                      if (Navigator.of(ctx).canPop()) Navigator.of(ctx).pop();
                      _showSnack(
                        _msg(
                          ctx: context,
                          en: 'Failed to update profile.',
                          ar: 'فشل تحديث الملف الشخصي.',
                        ),
                      );
                      return;
                    }

                    if (Navigator.of(ctx).canPop())
                      Navigator.of(ctx).pop(); // close loading
                    Navigator.of(ctx).pop(); // close sheet
                    _showSnack(
                      _msg(
                        ctx: context,
                        en: 'Profile updated ✅',
                        ar: 'تم تحديث الملف ✅',
                      ),
                    );
                  },
                  child: Text(ss.tr('save_changes')),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ================== Cards (Real - Firestore) ==================

  void _openAddCardSheet({required String currentMasked}) {
    final auth = context.read<AuthProvider>();
    final user = auth.currentUser;

    if (user == null) {
      _showSnack(context.s.tr('please_sign_in'));
      return;
    }

    final cardController = TextEditingController();
    final validThruController = TextEditingController(text: user.validThru);
    final cvvController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (ctx) {
        final c = ctx.c;
        final s = ctx.s;
        return Padding(
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 16.h,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 16.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  margin: EdgeInsets.only(bottom: 12.h),
                  decoration: BoxDecoration(
                    color: c.divider,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  s.tr('add_new_card'),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: c.textPrimary,
                  ),
                ),
              ),
              SizedBox(height: 12.h),

              _Input(
                controller: cardController,
                label: _msg(ctx: ctx, en: 'Card number', ar: 'رقم البطاقة'),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    child: _Input(
                      controller: validThruController,
                      label: _msg(
                        ctx: ctx,
                        en: 'Valid thru (MM/YY)',
                        ar: 'الصلاحية (MM/YY)',
                      ),
                      keyboardType: TextInputType.datetime,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: _Input(
                      controller: cvvController,
                      label: 'CVV',
                      keyboardType: TextInputType.number,
                      obscure: true,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: c.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  onPressed: () async {
                    final rawCard = cardController.text.trim();
                    final valid = validThruController.text.trim();
                    final cvv = cvvController.text.trim();

                    if (rawCard.isEmpty || valid.isEmpty || cvv.isEmpty) {
                      _showSnack(
                        _msg(
                          ctx: context,
                          en: 'Please fill all fields.',
                          ar: 'يرجى تعبئة جميع الحقول.',
                        ),
                      );
                      return;
                    }

                    final digits = rawCard.replaceAll(RegExp(r'\D'), '');
                    if (digits.length < 12) {
                      _showSnack(
                        _msg(
                          ctx: context,
                          en: 'Card number looks invalid.',
                          ar: 'رقم البطاقة غير صحيح.',
                        ),
                      );
                      return;
                    }

                    if (!RegExp(r'^\d{2}\/\d{2}$').hasMatch(valid)) {
                      _showSnack(
                        _msg(
                          ctx: context,
                          en: 'Valid thru must be MM/YY.',
                          ar: 'الصلاحية يجب أن تكون MM/YY.',
                        ),
                      );
                      return;
                    }

                    if (cvv.length < 3) {
                      _showSnack(
                        _msg(
                          ctx: context,
                          en: 'CVV looks invalid.',
                          ar: 'CVV غير صحيح.',
                        ),
                      );
                      return;
                    }

                    showDialog(
                      context: ctx,
                      barrierDismissible: false,
                      builder: (_) =>
                          const Center(child: CircularProgressIndicator()),
                    );

                    try {
                      await FirestoreService.instance.updateCard(
                        uid: user.uid,
                        cardNumber: _maskCard(rawCard),
                        validThru: valid,
                        cvv: '***', // أمنياً لا نخزن CVV الحقيقي
                      );
                      await auth.refreshUser();
                    } catch (_) {
                      if (Navigator.of(ctx).canPop()) Navigator.of(ctx).pop();
                      _showSnack(
                        _msg(
                          ctx: context,
                          en: 'Failed to add card.',
                          ar: 'فشل إضافة البطاقة.',
                        ),
                      );
                      return;
                    }

                    if (Navigator.of(ctx).canPop())
                      Navigator.of(ctx).pop(); // close loading
                    Navigator.of(ctx).pop(); // close sheet
                    _showSnack(
                      _msg(
                        ctx: context,
                        en: 'Card updated 💳',
                        ar: 'تم تحديث البطاقة 💳',
                      ),
                    );
                  },
                  child: Text(
                    _msg(ctx: ctx, en: 'Save card', ar: 'حفظ البطاقة'),
                  ),
                ),
              ),

              SizedBox(height: 8.h),
              Text(
                _msg(
                  ctx: ctx,
                  en: 'Current: $currentMasked',
                  ar: 'الحالي: $currentMasked',
                ),
                style: TextStyle(color: c.textSecondary, fontSize: 12.sp),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openCardsSheet() {
    final auth = context.read<AuthProvider>();
    final user = auth.currentUser;

    if (user == null) {
      _showSnack(context.s.tr('please_sign_in'));
      return;
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: context.c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (ctx) {
        final c = ctx.c;
        final s = ctx.s;

        final cardMasked = user.cardNumber.isNotEmpty
            ? user.cardNumber
            : '**** **** **** 1234';

        return Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40.w,
                height: 4.h,
                margin: EdgeInsets.only(bottom: 12.h),
                decoration: BoxDecoration(
                  color: c.divider,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  s.tr('cards_accounts'),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: c.textPrimary,
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              ListTile(
                leading: Icon(Icons.credit_card, color: c.icon),
                title: Text(cardMasked, style: TextStyle(color: c.textPrimary)),
                subtitle: Text(
                  s.tr('primary_debit_card'),
                  style: TextStyle(color: c.textSecondary),
                ),
                trailing: Text(
                  s.tr('active'),
                  style: TextStyle(color: c.success),
                ),
              ),
              SizedBox(height: 8.h),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: c.primary,
                    side: BorderSide(color: c.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _openAddCardSheet(currentMasked: cardMasked);
                  },
                  icon: const Icon(Icons.add),
                  label: Text(s.tr('add_new_card')),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ================== Security sheet (كما هو) ==================

  void _openSecuritySheet() {
    final currentPassController = TextEditingController();
    final newPassController = TextEditingController();
    final confirmPassController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (ctx) {
        final c = ctx.c;
        final s = ctx.s;
        return Padding(
          padding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            top: 16.h,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 16.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  margin: EdgeInsets.only(bottom: 12.h),
                  decoration: BoxDecoration(
                    color: c.divider,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              Text(
                s.tr('security'),
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: c.textPrimary,
                ),
              ),
              SizedBox(height: 12.h),
              _Input(
                controller: currentPassController,
                label: s.tr('current_password'),
                obscure: true,
              ),
              SizedBox(height: 10.h),
              _Input(
                controller: newPassController,
                label: s.tr('new_password'),
                obscure: true,
              ),
              SizedBox(height: 10.h),
              _Input(
                controller: confirmPassController,
                label: s.tr('confirm_new_password'),
                obscure: true,
              ),
              SizedBox(height: 16.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: c.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  onPressed: () {
                    if (newPassController.text.trim().isEmpty ||
                        newPassController.text != confirmPassController.text) {
                      _showSnack(s.tr('passwords_do_not_match'));
                      return;
                    }
                    Navigator.of(ctx).pop();
                    _showSnack(s.tr('password_updated_demo'));
                  },
                  child: Text(s.tr('update_password')),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openLanguageSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (ctx) {
        final c = ctx.c;
        final s = ctx.s;
        final lang = ctx.watch<LanguageProvider>();

        return Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40.w,
                height: 4.h,
                margin: EdgeInsets.only(bottom: 12.h),
                decoration: BoxDecoration(
                  color: c.divider,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  s.tr('app_language'),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: c.textPrimary,
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              RadioListTile<String>(
                value: 'en',
                groupValue: lang.code,
                activeColor: c.primary,
                title: Text('English', style: TextStyle(color: c.textPrimary)),
                onChanged: (val) {
                  if (val == null) return;
                  ctx.read<LanguageProvider>().setLocale(val);
                  Navigator.of(ctx).pop();
                  _showSnack(ctx.s.tr('language_changed_en'));
                },
              ),
              RadioListTile<String>(
                value: 'ar',
                groupValue: lang.code,
                activeColor: c.primary,
                title: Text('العربية', style: TextStyle(color: c.textPrimary)),
                onChanged: (val) {
                  if (val == null) return;
                  ctx.read<LanguageProvider>().setLocale(val);
                  Navigator.of(ctx).pop();
                  _showSnack(ctx.s.tr('language_changed_ar'));
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _openSettingsBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (ctx) {
        final c = ctx.c;
        final s = ctx.s;
        return Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40.w,
                height: 4.h,
                margin: EdgeInsets.only(bottom: 12.h),
                decoration: BoxDecoration(
                  color: c.divider,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  s.tr('quick_settings'),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: c.textPrimary,
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              ListTile(
                leading: Icon(Icons.lock_outline, color: c.icon),
                title: Text(
                  s.tr('security'),
                  style: TextStyle(color: c.textPrimary),
                ),
                subtitle: Text(
                  s.tr('security_sub'),
                  style: TextStyle(color: c.textSecondary),
                ),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _openSecuritySheet();
                },
              ),
              ListTile(
                leading: Icon(Icons.language_outlined, color: c.icon),
                title: Text(
                  s.tr('language'),
                  style: TextStyle(color: c.textPrimary),
                ),
                subtitle: Text(
                  '${s.tr('current')}: ${ctx.watch<LanguageProvider>().code.toUpperCase()}',
                  style: TextStyle(color: c.textSecondary),
                ),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _openLanguageSheet();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ================== BUILD ==================

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final s = context.s;

    final auth = context.watch<AuthProvider>();
    final user = auth.currentUser;

    final themeProvider = context.watch<ThemeProvider>();
    final isDark = themeProvider.isDark;

    final biometric = context.watch<BiometricProvider>();
    final fingerprintValue = biometric.enabled;
    final fingerprintSub = biometric.loading
        ? _msg(ctx: context, en: 'Checking…', ar: 'جارِ التحقق…')
        : s.tr('biometric_login_sub');

    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    s.tr('profile'),
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: _openSettingsBottomSheet,
                    icon: Icon(Icons.settings_outlined, color: c.icon),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: c.surface,
                  borderRadius: BorderRadius.circular(24.r),
                  border: Border.all(color: c.border),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(
                        Theme.of(context).brightness == Brightness.dark
                            ? 0.45
                            : 0.10,
                      ),
                      blurRadius: 30,
                      offset: const Offset(0, 18),
                      spreadRadius: -12,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 32.r,
                      backgroundImage: const NetworkImage(
                        'https://i.pravatar.cc/150?img=11',
                      ),
                      backgroundColor: c.divider,
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.name ?? s.tr('guest_user'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: c.textPrimary,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            user?.email ?? s.tr('no_email'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: c.textSecondary,
                              fontSize: 13.sp,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Row(
                            children: [
                              Text(
                                '${s.tr('balance')}:',
                                style: TextStyle(
                                  color: c.textSecondary,
                                  fontSize: 13.sp,
                                ),
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                '\$${(user?.balance ?? 0).toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: c.textPrimary,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _openEditProfileSheet,
                      icon: Icon(Icons.edit_outlined, color: c.icon),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              Text(
                s.tr('account'),
                style: TextStyle(
                  color: c.textSecondary,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),

              _ProfileTile(
                icon: Icons.person_outline_rounded,
                iconBg: c.primary.withOpacity(0.14),
                title: s.tr('personal_information'),
                subtitle: s.tr('personal_information_sub'),
                onTap: _openEditProfileSheet,
              ),
              SizedBox(height: 8.h),
              _ProfileTile(
                icon: Icons.credit_card_rounded,
                iconBg: c.secondary.withOpacity(0.14),
                title: s.tr('cards_accounts'),
                subtitle: s.tr('cards_accounts_sub'),
                onTap: _openCardsSheet,
              ),
              SizedBox(height: 8.h),
              _ProfileTile(
                icon: Icons.lock_outline_rounded,
                iconBg: c.error.withOpacity(0.10),
                title: s.tr('security'),
                subtitle: s.tr('security_sub'),
                onTap: _openSecuritySheet,
              ),

              SizedBox(height: 20.h),

              Text(
                s.tr('preferences'),
                style: TextStyle(
                  color: c.textSecondary,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),

              _SwitchTile(
                icon: Icons.dark_mode_outlined,
                iconBg: c.primary.withOpacity(0.14),
                title: s.tr('dark_mode'),
                subtitle: isDark ? s.tr('dark_on') : s.tr('light_on'),
                value: isDark,
                onChanged: (val) {
                  themeProvider.setDark(val);
                  _showSnack(
                    val ? s.tr('dark_enabled') : s.tr('light_enabled'),
                  );
                },
              ),
              SizedBox(height: 8.h),
              _SwitchTile(
                icon: Icons.notifications_active_outlined,
                iconBg: c.success.withOpacity(0.14),
                title: s.tr('push_notifications'),
                subtitle: s.tr('push_notifications_sub'),
                value: _notifications,
                onChanged: (val) {
                  setState(() => _notifications = val);
                  _showSnack(
                    val ? s.tr('notifications_on') : s.tr('notifications_off'),
                  );
                },
              ),
              SizedBox(height: 8.h),

              _SwitchTile(
                icon: Icons.fingerprint_rounded,
                iconBg: c.secondary.withOpacity(0.14),
                title: s.tr('biometric_login'),
                subtitle: fingerprintSub,
                value: fingerprintValue,
                onChanged: (val) async {
                  final enabled = await context
                      .read<BiometricProvider>()
                      .setEnabled(
                        value: val,
                        reason: _msg(
                          ctx: context,
                          en: 'Enable biometric login for Balance Pro',
                          ar: 'تفعيل الدخول بالبصمة لتطبيق Balance Pro',
                        ),
                      );

                  if (!mounted) return;
                  _showSnack(
                    enabled
                        ? _msg(
                            ctx: context,
                            en: 'Biometric enabled ✅',
                            ar: 'تم تفعيل البصمة ✅',
                          )
                        : (val
                              ? _msg(
                                  ctx: context,
                                  en: 'Authentication cancelled',
                                  ar: 'تم إلغاء التحقق',
                                )
                              : _msg(
                                  ctx: context,
                                  en: 'Biometric disabled',
                                  ar: 'تم إيقاف البصمة',
                                )),
                  );
                },
              ),

              SizedBox(height: 20.h),

              Text(
                s.tr('support'),
                style: TextStyle(
                  color: c.textSecondary,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),

              _ProfileTile(
                icon: Icons.help_outline_rounded,
                iconBg: c.primary.withOpacity(0.14),
                title: s.tr('help_center'),
                subtitle: s.tr('help_center_sub'),
                onTap: _openHelpCenterDialog,
              ),
              SizedBox(height: 8.h),
              _ProfileTile(
                icon: Icons.privacy_tip_outlined,
                iconBg: c.secondary.withOpacity(0.14),
                title: s.tr('privacy_policy'),
                subtitle: s.tr('privacy_policy_sub'),
                onTap: _openPrivacyDialog,
              ),

              SizedBox(height: 24.h),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _signOut,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    backgroundColor: c.surface,
                    foregroundColor: c.textPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.r),
                    ),
                    side: BorderSide(color: c.border),
                  ),
                  icon: const Icon(Icons.logout_rounded),
                  label: Text(
                    s.tr('log_out'),
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _ProfileTile({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Material(
      color: c.surface,
      borderRadius: BorderRadius.circular(18.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(18.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          child: Row(
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: c.icon, size: 20.sp),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: c.textPrimary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      subtitle,
                      style: TextStyle(color: c.textSecondary, fontSize: 12.sp),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14.sp,
                color: c.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchTile({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Material(
      color: c.surface,
      borderRadius: BorderRadius.circular(18.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, color: c.icon, size: 20.sp),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: c.textPrimary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    style: TextStyle(color: c.textSecondary, fontSize: 12.sp),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: c.primary,
              activeTrackColor: c.primary.withOpacity(0.25),
              inactiveThumbColor: c.textSecondary.withOpacity(0.5),
              inactiveTrackColor: c.divider,
            ),
          ],
        ),
      ),
    );
  }
}

class _Input extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final TextInputType? keyboardType;
  final bool obscure;

  const _Input({
    required this.controller,
    required this.label,
    this.keyboardType,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscure,
      style: TextStyle(color: c.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: c.textSecondary),
        filled: true,
        fillColor: c.surface,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: c.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: c.primary),
        ),
      ),
    );
  }
}
