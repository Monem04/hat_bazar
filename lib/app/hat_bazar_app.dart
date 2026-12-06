import 'package:flutter/material.dart';
import 'package:hat_bazar/app/app_colors.dart';
import 'package:hat_bazar/app/app_theme.dart';
import 'package:hat_bazar/app/routes.dart';
import 'package:hat_bazar/features/auth/presentations/screens/splash_screen.dart';

class HatBazarApp extends StatelessWidget {
  const HatBazarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hat Bazar',
      initialRoute: SplashScreen.name,
      onGenerateRoute: Routes.onGenerateRoute,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
    );
  }
}
