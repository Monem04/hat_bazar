import 'package:flutter/cupertino.dart';
import 'package:hat_bazar/l10n/app_localizations.dart';

extension LocalizationExtension on BuildContext{
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}