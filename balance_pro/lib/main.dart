import 'package:balance_pro/features/auth/state/auth_provider.dart';
import 'package:balance_pro/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:balance_pro/features/splash/presentation/screeens/splash_screee.dart';
import 'package:balance_pro/shared/state/language_provider.dart';
import 'package:balance_pro/shared/state/nav_provider.dart';
import 'package:balance_pro/shared/state/remote_config_provider.dart';
import 'package:balance_pro/shared/state/theme_provider.dart';
import 'package:balance_pro/features/transactions/state/transaction_provider.dart';
import 'package:balance_pro/shared/widgets/bottom_nav_bar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'firebase_options.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/sign_up_screen.dart';
import 'package:balance_pro/shared/state/biometric_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final langProvider = LanguageProvider();
  await langProvider.load();

  final biometricProvider = BiometricProvider();
  await biometricProvider.load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()..init()),
        ChangeNotifierProvider(create: (_) => NavProvider()),
        ChangeNotifierProvider(create: (_) => TransactionProvider()),
        ChangeNotifierProvider(create: (_) => RemoteConfigProvider()..load()),
        ChangeNotifierProvider(create: (_) => langProvider),

        ChangeNotifierProvider(create: (_) => biometricProvider),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (_, __) {
        return Consumer<ThemeProvider>(
          builder: (context, theme, _) {
            final lang = context.watch<LanguageProvider>();

            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Balance Pro',
              theme: _lightTheme,
              darkTheme: _darkTheme,
              themeMode: theme.themeMode,
              locale: lang.locale,
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [Locale('en'), Locale('ar')],
              home: theme.initialized
                  ? const SplashScreen()
                  : const _BootLoader(),
              routes: {
                '/login': (_) => const LoginScreen(),
                '/home': (_) => const BottomPage(),
                '/signup': (_) => const SignUpScreen(),
                '/splash': (_) => const SplashScreen(),
                '/onboarding': (_) => const OnboardingScreen(),
              },
            );
          },
        );
      },
    );
  }
}

class _BootLoader extends StatelessWidget {
  const _BootLoader();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF050505),
      body: Center(child: CircularProgressIndicator()),
    );
  }
}

/// ================== Light Theme ==================
final ThemeData _lightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: const Color(0xFFF4EDE1),
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.deepPurple,
    brightness: Brightness.light,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    foregroundColor: Colors.black87,
    elevation: 0,
  ),
  snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
);

/// ================== Dark Theme ==================
final ThemeData _darkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF05070D),
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.deepPurple,
    brightness: Brightness.dark,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
);
