import 'package:flutter/material.dart';
import 'src/core/routing/app_router.dart';
import 'src/core/theme/app_theme_data.dart';
import 'src/core/localization/l10n.dart';

void main() {
  runApp(const SiteBuddyApp());
}

class SiteBuddyApp extends StatelessWidget {
  const SiteBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'SiteBuddy',
      themeMode: ThemeMode.light,
      theme: AppThemeData.lightTheme,
      darkTheme: AppThemeData.darkTheme,
      routerConfig: AppRouter.router,
      localizationsDelegates: const [
        L10n.delegate,
      ],
      supportedLocales: L10n.supportedLocales,
    );
  }
}