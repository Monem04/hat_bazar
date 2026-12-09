import 'package:flutter/material.dart';
import 'package:hat_bazar/app/extensions/localization_extension.dart';
import 'package:hat_bazar/features/shared/presentation/widgets/theme_switcher.dart';

import '../../../shared/presentation/widgets/language_switcher.dart';

class ResetOtpScreen extends StatefulWidget {
  const ResetOtpScreen({super.key});

  static const String name = '/reset-otp';

  @override
  State<ResetOtpScreen> createState() => _ResetOtpScreenState();
}

class _ResetOtpScreenState extends State<ResetOtpScreen> {
  @override
  Widget build(BuildContext context) {
   // final localizationProvider = context.read<LocalizationProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.signUp)),
      body: Column(
        children: [
          LanguageSwitcher(),
          ThemeSwitcher()
        ],
      ),
    );
  }
}


