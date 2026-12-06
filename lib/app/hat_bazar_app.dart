import 'package:flutter/material.dart';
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
    );
  }
}
