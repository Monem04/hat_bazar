import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/app_localizations.dart';

class LocalizationProvider extends ChangeNotifier{
  final String _localeKey = 'locale';

  Locale _locale = Locale('en');

  Locale get locale => _locale;

  List<Locale> get supportedLocales => AppLocalizations.supportedLocales;

  void changeLocale(Locale newLocale){
    _locale = newLocale;
    _saveLocale();
    notifyListeners();
  }

  Future<void> _saveLocale()async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, _locale.languageCode);
  }

  Future<void> loadLocale()async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? saveLocale = prefs.getString(_localeKey);
    if(saveLocale != null){
      _locale = Locale(saveLocale);
    }
  }

}