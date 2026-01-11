class AppStrings {
  AppStrings._();

  static const Map<String, Map<String, String>> _t = {
    'en': {
      // App
      'app_name': 'Balance Pro',

      // Common
      'cancel': 'Cancel',
      'save_changes': 'Save changes',
      'active': 'Active',
      'demo': '(Demo)',

      // Splash
      'splash_tagline': 'Smart personal finance made simple',
      'greeting_morning': 'Good morning',
      'greeting_afternoon': 'Good afternoon',
      'greeting_evening': 'Good evening',

      'sent_money': 'Sent \$@amount to @name',
      'request_sent': 'Request sent: \$@amount to @name',
      'top_up_done': 'Top up \$@amount via @method',

      'open_route': 'Open: @route',
      'profile_coming': 'Profile coming soon',
      'notifications_coming': 'Notifications coming soon',
      'search_coming': 'Search coming soon',
      'action_not_available': 'Action not available',

      'guest_user': 'Guest',
      'no_email': 'No email',
      'balance': 'Balance',

      'light_on': 'Light mode is on',
      'dark_enabled': 'Dark mode enabled',
      'light_enabled': 'Light mode enabled',
      'notifications_on': 'Push notifications enabled 🔔',
      'notifications_off': 'Push notifications disabled 🔕',

      'help_center_body': 'Here you can find FAQs and contact support. (Demo)',
      'privacy_body': 'We respect your privacy and protect your data. (Demo)',

      'profile_updated_demo': 'Profile updated successfully ✅ (Demo)',
      'password_updated_demo': 'Password updated (Demo) 🔐',
      'add_card_demo': 'Add new card flow (Demo) 💳',

      'primary_debit_card': 'Primary debit card',
      'current': 'Current',

      // Onboarding
      'skip': 'Skip',
      'next': 'Next',
      'get_started': 'Get started',
      'onb_1_title': 'Track spending easily',
      'onb_1_subtitle': 'Clean analytics to understand your habits.',
      'onb_2_title': 'Send & request money',
      'onb_2_subtitle': 'Quick actions for daily transfers.',
      'onb_3_title': 'Alerts that matter',
      'onb_3_subtitle': 'Stay on budget with smart notifications.',

      // Auth
      'welcome_back': 'Welcome back',
      'sign_in_to_continue': 'Sign in to continue',
      'sign_in': 'Sign in',
      'sign_up': 'Sign up',
      'create_account': 'Create account',
      'sign_up_subtitle': 'Sign up to start managing your balance',
      'full_name': 'Full name',
      'email': 'Email',
      'password': 'Password',
      'confirm_password': 'Confirm password',
      'forgot_password': 'Forgot password?',
      'forgot_password_demo': 'Forgot password flow (demo)',
      'no_user_found': 'No user found with this email.',
      'already_have_account': 'Already have an account?',
      'dont_have_account': "Don't have an account?",
      'password_min_6': 'Password must be at least 6 characters',
      'enter_email': 'Please enter your email',
      'enter_name': 'Please enter your name',
      'confirm_password_hint': 'Please confirm your password',
      'passwords_not_match': 'Passwords do not match',

      // Profile
      'profile': 'Profile',
      'account': 'Account',
      'preferences': 'Preferences',
      'support': 'Support',
      'personal_information': 'Personal Information',
      'personal_information_sub': 'Name, phone number, and address',
      'cards_accounts': 'Cards & Accounts',
      'cards_accounts_sub': 'Manage your linked cards',
      'security': 'Security',
      'security_sub': 'Change password and 2FA',
      'dark_mode': 'Dark Mode',
      'dark_on': 'Dark mode is on',
      'dark_off': 'Light mode is on',
      'push_notifications': 'Push Notifications',
      'push_notifications_sub': 'Get updates and alerts',
      'biometric_login': 'Biometric Login',
      'biometric_login_sub': 'Use fingerprint or face ID',
      'help_center': 'Help Center',
      'help_center_sub': 'FAQs and customer support',
      'privacy_policy': 'Privacy Policy',
      'privacy_policy_sub': 'How we protect your data',
      'log_out': 'Log out',
      'log_out_title': 'Log out',
      'log_out_confirm': 'Are you sure you want to log out from Balance Pro?',
      'profile_updated': 'Profile updated successfully ✅ (Demo)',
      'password_updated': 'Password updated (Demo) 🔐',
      'passwords_do_not_match': 'Passwords do not match ❌',
      'biometric_demo': 'Biometric toggle pressed (Demo) 👆',
      'notifications_on_ar': 'Push notifications enabled 🔔',
      'notifications_off_ar': 'Push notifications disabled 🔕',
      'help_center_faq_title': 'Frequently asked questions',
      'help_center_contact_title': 'Contact support',
      'contact_email': 'Email',
      'contact_hours': 'Hours',
      'contact_hours_value': 'Daily, 9:00 AM – 6:00 PM',
      'contact_note': 'Note',
      'contact_note_value': 'We reply within 24–48 hours.',

      'help_q1': 'How do I edit my profile?',
      'help_a1':
          'Go to Profile → Personal Information, update your name/phone/address, then Save.',
      'help_q2': 'How do I add a new card?',
      'help_a2':
          'Go to Profile → Cards & Accounts → Add new card, then enter details and save.',
      'help_q3': 'Why biometric login may not work?',
      'help_a3':
          'Make sure your device supports biometrics and you have a fingerprint/face enrolled in system settings.',

      'privacy_intro_title': 'Overview',
      'privacy_intro_body':
          'Balance Pro respects your privacy. This policy explains what data we collect and how we use it.',
      'privacy_data_title': 'Data we collect',
      'privacy_data_body':
          'We may store your profile info (name, email, phone, address) and card display data (masked card number). We do not store sensitive card security codes.',
      'privacy_security_title': 'Security',
      'privacy_security_body':
          'We use secure authentication and follow best practices to protect your data. Always keep your account password private.',
      'privacy_rights_title': 'Your rights',
      'privacy_rights_body':
          'You can request updating or deleting your personal data by contacting support.',
      'privacy_contact_title': 'Contact',
      'privacy_contact_body':
          'If you have privacy questions, contact support at: support@balancepro.app',

      'edit_personal_info': 'Edit personal information',
      'phone_number': 'Phone number',
      'address': 'Address',

      'cards_primary': 'Primary debit card',
      'add_new_card': 'Add new card',
      'add_new_card_demo': 'Add new card flow (Demo) 💳',

      'current_password': 'Current password',
      'new_password': 'New password',
      'confirm_new_password': 'Confirm new password',
      'update_password': 'Update password',

      'quick_settings': 'Quick Settings',
      'language': 'Language',
      'app_language': 'App Language',
      'language_changed_en': 'Language changed to English 🌐',
      'language_changed_ar': 'Language changed to Arabic 🌐',

      // Home
      'please_sign_in': 'Please sign in to view your dashboard.',
      'available_balance': 'Available balance',
      'top_up': 'Top up',
      'transfer': 'Transfer',
      'spending': 'Spending',
      'savings': 'Savings',
      'this_month': 'This month',
      'this_week': 'This week',
      'quick_actions': 'Quick actions',
      'shortcuts': 'Shortcuts',
      'syncing': 'Syncing…',
      'remote_unavailable': 'Remote content unavailable',
      'quick_send': 'Quick Send',
      'tap_contact': 'Tap a contact',
      'no_contacts': 'No contacts available',
      'recent_transactions': 'Recent Transactions',
      'see_all': 'See all',
      'no_transactions': 'No transactions yet',
      'make_top_up': 'Make a top up',

      // ===== Notifications =====
      'notifications': 'Notifications',
      'mark_as_read': 'Mark as read',
      'all': 'All',
      'promo': 'Promo',
      'system': 'System',
      'no_notifications': 'No notifications',
      'notif_deleted': 'Notification deleted',

      // ===== Statistics =====
      'analytics': 'Analytics',
      'transactions': 'Transactions',
      'select_month': 'Select month',
      'close': 'Close',
      'total_balance': 'Total balance',
      'income': 'Income',
      'expenses': 'Expenses',
      'expense': 'Expense',
      'higher_than_last_month': 'higher than last month',
      'spent_vs_last_month': 'spent vs last month',

      // ===== Months =====
      'm_jan': 'Jan',
      'm_feb': 'Feb',
      'm_mar': 'Mar',
      'm_apr': 'Apr',
      'm_may': 'May',
      'm_jun': 'Jun',
    },

    'ar': {
      // App
      'app_name': 'Balance Pro',
      'greeting_morning': 'صباح الخير',
      'greeting_afternoon': 'مساء الخير',
      'greeting_evening': 'مساء الخير',

      'sent_money': 'تم إرسال ‎\$@amount إلى @name',
      'request_sent': 'تم إرسال طلب: ‎\$@amount إلى @name',
      'top_up_done': 'تم شحن ‎\$@amount عبر @method',

      'open_route': 'فتح: @route',
      'profile_coming': 'الملف الشخصي قريبًا',
      'notifications_coming': 'الإشعارات قريبًا',
      'search_coming': 'البحث قريبًا',
      'action_not_available': 'الإجراء غير متاح',

      'guest_user': 'ضيف',
      'no_email': 'لا يوجد بريد',
      'balance': 'الرصيد',

      'light_on': 'الوضع الفاتح مفعل',
      'dark_enabled': 'تم تفعيل الوضع الداكن',
      'light_enabled': 'تم تفعيل الوضع الفاتح',
      'notifications_on': 'تم تفعيل الإشعارات 🔔',
      'notifications_off': 'تم إيقاف الإشعارات 🔕',

      'help_center_body':
          'هنا ستجد الأسئلة الشائعة وطريقة التواصل مع الدعم. (تجريبي)',
      'privacy_body': 'نحترم خصوصيتك ونحمي بياناتك. (تجريبي)',
      'profile_updated_demo': 'تم تحديث الملف بنجاح ✅ (تجريبي)',
      'password_updated_demo': 'تم تحديث كلمة المرور 🔐 (تجريبي)',
      'add_card_demo': 'إضافة بطاقة جديدة (تجريبي) 💳',

      'primary_debit_card': 'البطاقة الأساسية',
      'current': 'الحالي',

      // Common
      'cancel': 'إلغاء',
      'save_changes': 'حفظ التغييرات',
      'active': 'نشط',
      'demo': '(تجريبي)',

      // Splash
      'splash_tagline': 'إدارة مالية ذكية وبسيطة',

      // Onboarding
      'skip': 'تخطي',
      'next': 'التالي',
      'get_started': 'ابدأ الآن',
      'onb_1_title': 'تتبّع المصروفات بسهولة',
      'onb_1_subtitle': 'تحليلات واضحة لفهم عاداتك المالية.',
      'onb_2_title': 'إرسال وطلب الأموال',
      'onb_2_subtitle': 'إجراءات سريعة للتحويلات اليومية.',
      'onb_3_title': 'تنبيهات تهمّك',
      'onb_3_subtitle': 'ابقَ ضمن الميزانية بإشعارات ذكية.',

      // Auth
      'welcome_back': 'مرحبًا بعودتك',
      'sign_in_to_continue': 'سجّل الدخول للمتابعة',
      'sign_in': 'تسجيل الدخول',
      'sign_up': 'إنشاء حساب',
      'create_account': 'إنشاء حساب',
      'sign_up_subtitle': 'أنشئ حسابًا لتبدأ بإدارة رصيدك',
      'full_name': 'الاسم الكامل',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'confirm_password': 'تأكيد كلمة المرور',
      'forgot_password': 'نسيت كلمة المرور؟',
      'forgot_password_demo': 'ميزة استعادة كلمة المرور (تجريبية)',
      'no_user_found': 'لا يوجد مستخدم بهذا البريد.',
      'already_have_account': 'لديك حساب بالفعل؟',
      'dont_have_account': 'لا تمتلك حسابًا؟',
      'password_min_6': 'كلمة المرور يجب أن تكون 6 أحرف على الأقل',
      'enter_email': 'يرجى إدخال البريد الإلكتروني',
      'enter_name': 'يرجى إدخال الاسم',
      'confirm_password_hint': 'يرجى تأكيد كلمة المرور',
      'passwords_not_match': 'كلمتا المرور غير متطابقتين',

      // Profile
      'profile': 'الملف الشخصي',
      'account': 'الحساب',
      'preferences': 'التفضيلات',
      'support': 'الدعم',
      'personal_information': 'المعلومات الشخصية',
      'personal_information_sub': 'الاسم، رقم الهاتف، والعنوان',
      'cards_accounts': 'البطاقات والحسابات',
      'cards_accounts_sub': 'إدارة البطاقات المرتبطة',
      'security': 'الأمان',
      'security_sub': 'تغيير كلمة المرور و 2FA',
      'dark_mode': 'الوضع الداكن',
      'dark_on': 'الوضع الداكن مفعل',
      'dark_off': 'الوضع الفاتح مفعل',
      'push_notifications': 'إشعارات التطبيق',
      'push_notifications_sub': 'تلقّي تحديثات وتنبيهات',
      'biometric_login': 'الدخول بالبصمة',
      'biometric_login_sub': 'استخدام البصمة أو Face ID',
      'help_center': 'مركز المساعدة',
      'help_center_sub': 'الأسئلة الشائعة والدعم',
      'privacy_policy': 'سياسة الخصوصية',
      'privacy_policy_sub': 'كيف نحمي بياناتك',
      'log_out': 'تسجيل الخروج',
      'log_out_title': 'تسجيل الخروج',
      'log_out_confirm': 'هل أنت متأكد أنك تريد تسجيل الخروج من Balance Pro؟',
      'profile_updated': 'تم تحديث الملف بنجاح ✅ (تجريبي)',
      'password_updated': 'تم تحديث كلمة المرور 🔐 (تجريبي)',
      'passwords_do_not_match': 'كلمتا المرور غير متطابقتين ❌',
      'biometric_demo': 'زر البصمة (تجريبي) 👆',
      'notifications_on_ar': 'تم تفعيل الإشعارات 🔔',
      'notifications_off_ar': 'تم إيقاف الإشعارات 🔕',

      'edit_personal_info': 'تعديل المعلومات الشخصية',
      'phone_number': 'رقم الهاتف',
      'address': 'العنوان',

      'cards_primary': 'البطاقة الأساسية',
      'add_new_card': 'إضافة بطاقة جديدة',
      'add_new_card_demo': 'إضافة بطاقة جديدة (تجريبي) 💳',

      'current_password': 'كلمة المرور الحالية',
      'new_password': 'كلمة المرور الجديدة',
      'confirm_new_password': 'تأكيد كلمة المرور الجديدة',
      'update_password': 'تحديث كلمة المرور',

      'quick_settings': 'إعدادات سريعة',
      'language': 'اللغة',
      'app_language': 'لغة التطبيق',
      'language_changed_en': 'تم تغيير اللغة إلى الإنجليزية 🌐',
      'language_changed_ar': 'تم تغيير اللغة إلى العربية 🌐',
      'help_center_faq_title': 'الأسئلة الشائعة',
      'help_center_contact_title': 'التواصل مع الدعم',
      'contact_email': 'البريد',
      'contact_hours': 'الساعات',
      'contact_hours_value': 'يوميًا، 9:00 صباحًا – 6:00 مساءً',
      'contact_note': 'ملاحظة',
      'contact_note_value': 'نرد عادة خلال 24–48 ساعة.',

      'help_q1': 'كيف أعدل بياناتي؟',
      'help_a1':
          'اذهب إلى الملف الشخصي → المعلومات الشخصية، عدّل بياناتك ثم اضغط حفظ.',
      'help_q2': 'كيف أضيف بطاقة جديدة؟',
      'help_a2':
          'اذهب إلى الملف الشخصي → البطاقات والحسابات → إضافة بطاقة جديدة ثم أدخل البيانات واحفظ.',
      'help_q3': 'لماذا قد لا تعمل البصمة؟',
      'help_a3':
          'تأكد أن الجهاز يدعم القياسات الحيوية وأنك أضفت بصمة/وجه من إعدادات النظام.',

      'privacy_intro_title': 'نظرة عامة',
      'privacy_intro_body':
          'يحترم Balance Pro خصوصيتك. تشرح هذه السياسة البيانات التي نجمعها وكيف نستخدمها.',
      'privacy_data_title': 'البيانات التي نجمعها',
      'privacy_data_body':
          'قد نخزن معلومات الملف الشخصي (الاسم، البريد، الهاتف، العنوان) وبيانات البطاقة للعرض (رقم بطاقة مُقنّع). لا نقوم بتخزين رموز أمان البطاقة الحساسة.',
      'privacy_security_title': 'الأمان',
      'privacy_security_body':
          'نستخدم تسجيل دخول آمن ونتبع أفضل الممارسات لحماية بياناتك. حافظ على كلمة مرور حسابك سرّية.',
      'privacy_rights_title': 'حقوقك',
      'privacy_rights_body':
          'يمكنك طلب تحديث أو حذف بياناتك الشخصية عبر التواصل مع الدعم.',
      'privacy_contact_title': 'التواصل',
      'privacy_contact_body':
          'لأي استفسار حول الخصوصية تواصل معنا عبر: support@balancepro.app',

      // ===== Notifications =====
      'notifications': 'الإشعارات',
      'mark_as_read': 'تعليم كمقروء',
      'all': 'الكل',
      'promo': 'عروض',
      'system': 'النظام',
      'no_notifications': 'لا توجد إشعارات',
      'notif_deleted': 'تم حذف الإشعار',

      // ===== Statistics =====
      'analytics': 'الإحصائيات',
      'transactions': 'المعاملات',
      'select_month': 'اختر الشهر',
      'close': 'إغلاق',
      'total_balance': 'إجمالي الرصيد',
      'income': 'دخل',
      'expenses': 'مصروفات',
      'expense': 'مصروف',
      'higher_than_last_month': 'أعلى من الشهر الماضي',
      'spent_vs_last_month': 'مصروف مقارنة بالشهر الماضي',

      // ===== Months =====
      'm_jan': 'يناير',
      'm_feb': 'فبراير',
      'm_mar': 'مارس',
      'm_apr': 'أبريل',
      'm_may': 'مايو',
      'm_jun': 'يونيو',

      // Home
      'please_sign_in': 'يرجى تسجيل الدخول لعرض لوحة التحكم.',
      'available_balance': 'الرصيد المتاح',
      'top_up': 'شحن',
      'transfer': 'تحويل',
      'spending': 'المصروفات',
      'savings': 'المدخرات',
      'this_month': 'هذا الشهر',
      'this_week': 'هذا الأسبوع',
      'quick_actions': 'إجراءات سريعة',
      'shortcuts': 'اختصارات',
      'syncing': 'جارِ المزامنة…',
      'remote_unavailable': 'المحتوى غير متاح حاليًا',
      'quick_send': 'إرسال سريع',
      'tap_contact': 'اضغط على جهة اتصال',
      'no_contacts': 'لا توجد جهات اتصال',
      'recent_transactions': 'آخر العمليات',
      'see_all': 'عرض الكل',
      'no_transactions': 'لا توجد عمليات بعد',
      'make_top_up': 'قم بعملية شحن',
    },
  };

  static String tr(String langCode, String key) {
    final lang = _t.containsKey(langCode) ? langCode : 'en';
    return _t[lang]?[key] ?? _t['en']?[key] ?? key;
  }
}
