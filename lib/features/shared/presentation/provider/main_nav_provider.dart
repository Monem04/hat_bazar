import 'package:flutter/material.dart';

class MianNavProvider extends ChangeNotifier{
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setIndex(int index){
    _selectedIndex = index;
    notifyListeners();
  }
}