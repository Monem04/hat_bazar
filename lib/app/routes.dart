
import 'package:flutter/material.dart';
import 'package:hat_bazar/features/auth/presentations/screens/splash_screen.dart';

class Routes {
  static Route<dynamic> onGenerateRoute(RouteSettings setting){
    Widget widget = SizedBox();
    switch (setting.name){
      case SplashScreen.name:
        widget = SplashScreen();
      case 'asas':
        widget = SizedBox();
    }
    return MaterialPageRoute(builder: (context) => widget);
  }
}