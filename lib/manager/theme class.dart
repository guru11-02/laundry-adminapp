import 'package:admin/manager/theme.dart';
import 'package:flutter/material.dart';

class Themeprovider with ChangeNotifier{

  ThemeData _themeData = lightmode;

  ThemeData get themeData => _themeData;

  set themeData(ThemeData themeData){
    _themeData = themeData;
    notifyListeners();
  }

  void toggleTheme(){
    if(themeData == lightmode){
      themeData = darkmode;
    }else{
      themeData = lightmode;
    }
  }

}