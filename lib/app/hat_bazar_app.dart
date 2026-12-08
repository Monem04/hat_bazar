import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hat_bazar/app/app_theme.dart';
import 'package:hat_bazar/app/providers/localization_provider.dart';
import 'package:hat_bazar/app/routes.dart';
import 'package:hat_bazar/features/auth/presentations/screens/splash_screen.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';

class HatBazarApp extends StatelessWidget {
  const HatBazarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=> LocalizationProvider()..loadLocale()),
      ],
      child: Consumer<LocalizationProvider>(
        builder: (context, localizationProvider, _) {
          return MaterialApp(
            title: 'Hat Bazar',
            initialRoute: SplashScreen.name,
            onGenerateRoute: Routes.onGenerateRoute,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.light,
            localizationsDelegates: [
              AppLocalizations.delegate, // Add this line
              ...GlobalMaterialLocalizations.delegates,
            ],
            supportedLocales: localizationProvider.supportedLocales,
              locale: localizationProvider.locale
          );
        }
      ),
    );
  }
}
