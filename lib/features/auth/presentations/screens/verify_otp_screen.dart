import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hat_bazar/app/app_colors.dart';
import 'package:hat_bazar/features/auth/presentations/screens/reset_otp_screen.dart';
import 'package:hat_bazar/features/auth/presentations/widgets/app_logo.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../widgets/resend_otp_section.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  static const String name = '/verify-Otp';

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final PinInputController _otpTEController = PinInputController();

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
                  const SizedBox(height: 120),
                  AppLogo(width: 120, height: 120),
                  const SizedBox(height: 16),
                  Text('Enter OTP Code', style: textTheme.titleLarge),
                  Text(
                    'A 4 digit otp has been sent to your email',
                    style: textTheme.bodyLarge?.copyWith(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  MaterialPinField(
                    pinController: _otpTEController,
                    length: 4,
                    //onCompleted: (pin) => print('PIN: $pin'),
                    //onChanged: (value) => print('Changed: $value'),
                    theme: MaterialPinTheme(
                      shape: MaterialPinShape.outlined,
                      fillColor: Colors.transparent,
                      completeFillColor: Colors.transparent,
                      completeBorderColor: Colors.transparent,
                      focusedFillColor: Colors.transparent,
                      borderColor: AppColors.themeColor,
                      spacing: 16,

                      // cellSize: Size(56, 64),
                      // borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _onTapSignInButton,
                    child: Text('Verify'),
                  ),
                  const SizedBox(height: 16),
                  ResendOtpSection(),
                  const SizedBox(height: 16),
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

  void dispose() {
    _otpTEController.dispose();
    super.dispose();
  }
}

