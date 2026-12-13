import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';

class ResendOtpSection extends StatefulWidget {
  const ResendOtpSection({super.key});

  @override
  State<ResendOtpSection> createState() => _ResendOtpSectionState();
}

class _ResendOtpSectionState extends State<ResendOtpSection> {
  Timer? _timer;
  int _start = 30;
  bool _showResendOtpButton = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();

    setState(() {
      _start = 30;
      _showResendOtpButton = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_start <= 1) {
        timer.cancel();

        setState(() {
          _start = 0;
          _showResendOtpButton = true;
        });
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  void _onTapResendOtpButton() {
    // TODO: Call your Resend OTP API here.
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (!_showResendOtpButton)
          RichText(
            text: TextSpan(
              children: [
                const TextSpan(
                  style: TextStyle(color: Colors.black54),
                  text: 'You can send OTP again after ',
                ),
                TextSpan(
                  style: TextStyle(
                    color: AppColors.themeColor,
                    fontWeight: FontWeight.w700,
                  ),
                  text: '${_start}s',
                ),
              ],
            ),
          ),

        const SizedBox(height: 16),

        if (_showResendOtpButton)
          TextButton(
            onPressed: _onTapResendOtpButton,
            child: const Text('Resend OTP'),
          ),
      ],
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
