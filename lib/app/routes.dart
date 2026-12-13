import 'package:flutter/material.dart';
import 'package:hat_bazar/features/auth/presentations/screens/reset_otp_screen.dart';
import 'package:hat_bazar/features/auth/presentations/screens/sign_in_screen.dart';
import 'package:hat_bazar/features/auth/presentations/screens/splash_screen.dart';
import 'package:hat_bazar/features/auth/presentations/screens/verify_otp_screen.dart';
import 'package:hat_bazar/features/shared/presentation/screens/main_nav_holder_screen.dart';

import '../features/auth/presentations/screens/sign_up_screen.dart';

class Routes {
  static Route<dynamic> onGenerateRoute(RouteSettings setting){
    late Widget widget;

    switch (setting.name){
      case SplashScreen.name:
        widget = SplashScreen();
      case SignUpScreen.name:
        widget = SignUpScreen();
      case SignInScreen.name:
        widget = SignInScreen();
      case ResetOtpScreen.name:
        widget = ResetOtpScreen();
      case VerifyOtpScreen.name:
        widget = VerifyOtpScreen();
      case MainNavHolderScreen.name:
        widget = MainNavHolderScreen();
    }
    return MaterialPageRoute(builder: (context) => widget);
  }
}