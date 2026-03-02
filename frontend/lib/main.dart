import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:flutter/services.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/providers/locale_provider.dart';
import 'package:histoires_prophetes/screens/auth/LoginPage.dart';
import 'package:histoires_prophetes/screens/favorite/favorite_screen.dart';
import 'package:histoires_prophetes/screens/onboarding/splashPage.dart';
import 'package:histoires_prophetes/screens/gamification/InviteFriendsPage.dart';
import 'package:histoires_prophetes/screens/history/HistoryPage.dart';
import 'package:histoires_prophetes/screens/notification/NotificationPage.dart';
import 'package:histoires_prophetes/screens/quiz/QuizIntroPage.dart';
import 'package:histoires_prophetes/screens/settings/ContactUsPage.dart';
import 'package:histoires_prophetes/screens/settings/SettingPage.dart';
import 'package:provider/provider.dart';
import 'providers/userProvider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  PaintingBinding.instance.imageCache.maximumSize = 100;
  PaintingBinding.instance.imageCache.maximumSizeBytes = 50 << 20; // 50 MB
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      // statusBarColor: AppColors.greenColor,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserStore()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LocaleProvider>(
      builder: (context, localeProvider, _) {
        return MaterialApp(
          locale: localeProvider.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          localeResolutionCallback: (locale, supported) {
            for (final s in supported) {
              if (s.languageCode == locale?.languageCode) return s;
            }
            return supported.first;
          },
          routes: {
            '/QuizIntroPage': (context) => const QuizIntroPage(),
            '/NotificationPage': (context) => const NotificationPage(),
            '/HistoryPage': (context) => const HistoryPage(),
            '/FavoriteScreen': (context) => const FavoriteScreen(),
            '/SettingsPage': (context) => const SettingsPage(),
            '/InviteFriendsPage': (context) => const InviteFriendsPage(),
            '/ContactUsPage': (context) => const ContactUsPage(),
            '/logout': (context) => const LoginPage(),
          },
          home: const SplashPage(),
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.greenColor,
              primary: AppColors.greenColor,
              secondary: AppColors.yellowColor,
            ),
            primaryColor: AppColors.greenColor,
          ),
        );
      },
    );
  }
}
