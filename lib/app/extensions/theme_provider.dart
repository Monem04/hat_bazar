import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/app_localizations.dart';

class ThemeProvider extends ChangeNotifier{
  final String _themeKey = 'locale';

  ThemeMode _mode = ThemeMode.system;

  ThemeMode get themeMode => _mode;

  List<ThemeMode> get themeModes => [
    .system,
    .dark,
    .light
  ];

  void changeThemeMode(ThemeMode newtheme){
    _mode = newtheme;
    _saveThemeMode();
    notifyListeners();
  }

  Future<void> _saveThemeMode()async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, _mode.name);
  }

  Future<void> loadThemeMode()async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? saveLocale = prefs.getString(_themeKey);
    if(saveLocale != null){
      _mode = ThemeMode.values.firstWhere((mode)=> mode.name == saveLocale);
    }
  }

}