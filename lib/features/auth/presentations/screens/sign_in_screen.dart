import 'package:flutter/material.dart';
import 'package:hat_bazar/app/app_colors.dart';
import 'package:hat_bazar/features/auth/presentations/screens/reset_otp_screen.dart';
import 'package:hat_bazar/features/auth/presentations/widgets/app_logo.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const String name = '/sign-In';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final textTheme = TextTheme.of(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const .all(8.0),
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  const SizedBox(height: 120,),
                  AppLogo(width: 120, height: 120),
                  const SizedBox(height: 16),
                  Text('Login Your Account', style: textTheme.titleLarge),
                  Text(
                    'Sign In with your account details',
                    style: textTheme.bodyLarge?.copyWith(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _emailTEController,
                    keyboardType: .emailAddress,
                    textInputAction: .next,
                    decoration: InputDecoration(hintText: 'Email'),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _passwordTEController,
                    obscureText: true,
                    obscuringCharacter: '*',
                    decoration: InputDecoration(hintText: 'password'),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _onTapSignInButton,
                    child: Text('Sign In'),
                  ),
                  const SizedBox(height: 16),
                  TextButton(onPressed: _onTapSignUpButton, child: Text('Sign Up',))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSignInButton() {
    Navigator.pushNamed(context, ResetOtpScreen.name);
  }

  void _onTapSignUpButton() {
    Navigator.pop(context);
  }

  void dispose(){
    _emailTEController.dispose();
    _passwordTEController.dispose();
    super.dispose();
  }
}
