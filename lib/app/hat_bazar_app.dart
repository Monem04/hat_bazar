import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hat_bazar/app/app_theme.dart';
import 'package:hat_bazar/app/extensions/theme_provider.dart';
import 'package:hat_bazar/app/providers/localization_provider.dart';
import 'package:hat_bazar/app/routes.dart';
import 'package:hat_bazar/features/auth/presentations/screens/splash_screen.dart';
import 'package:hat_bazar/features/shared/presentation/provider/main_nav_provider.dart';
import 'package:hat_bazar/features/shared/presentation/screens/main_nav_holder_screen.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';

class HatBazarApp extends StatelessWidget {
  const HatBazarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => LocalizationProvider()..loadLocale(),
        ),
        ChangeNotifierProvider(create: (_) => ThemeProvider()..loadThemeMode()),
        ChangeNotifierProvider(create: (_) => MianNavProvider())
      ],
      child: Consumer<LocalizationProvider>(
        builder: (context, localizationProvider, _) {
          return Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return MaterialApp(
                title: 'Hat Bazar',
                initialRoute: SplashScreen.name,
                onGenerateRoute: Routes.onGenerateRoute,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeProvider.themeMode,
                localizationsDelegates: [
                  AppLocalizations.delegate, // Add this line
                  ...GlobalMaterialLocalizations.delegates,
                ],
                supportedLocales: localizationProvider.supportedLocales,
                locale: localizationProvider.locale,
              );
            }
          );
        },
      ),
    );
  }
}
