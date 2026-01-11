import 'package:balance_pro/core/localization/app_String.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../shared/state/language_provider.dart';

extension StringX on BuildContext {
  AppStringsProxy get s => AppStringsProxy(this);
}

class AppStringsProxy {
  final BuildContext context;
  AppStringsProxy(this.context);

  String tr(String key) {
    final code = context.read<LanguageProvider>().code;
    return AppStrings.tr(code, key);
  }
}
