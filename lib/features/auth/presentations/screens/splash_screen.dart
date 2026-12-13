import 'package:flutter/material.dart';
import 'package:hat_bazar/features/auth/presentations/screens/sign_up_screen.dart';
import 'package:hat_bazar/features/shared/presentation/screens/main_nav_holder_screen.dart';

import '../widgets/app_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String name = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _moveToNextScreen();
  }

  Future<void> _moveToNextScreen() async{
    await Future.delayed(const Duration(seconds: 3));
    //Navigator.pushReplacementNamed(context, SignUpScreen.name);
    Navigator.pushReplacementNamed(context, MainNavHolderScreen.name);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Expanded(child: AppLogo()),
              CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}
