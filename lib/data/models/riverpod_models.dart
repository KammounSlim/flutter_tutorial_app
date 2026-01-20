import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BrightnessModeModel extends ChangeNotifier {

  static const String themeModeKey = 'themeModeKey';
  bool isLightMode;
  BrightnessModeModel({required this.isLightMode});

  Future<void> initBrightnessMode() async {
    // Shared Preferences
    final prefs = await SharedPreferences.getInstance();
    isLightMode = prefs.getBool(themeModeKey) ?? true;
    notifyListeners();
  }
  
  void changeBrightness() {
    isLightMode = !isLightMode;
    notifyListeners();
  }
}

class SelectedPageModel extends ChangeNotifier {

  String selectedPage = '/home';
  SelectedPageModel({required this.selectedPage});

  void updateSelectedPage(String newPage) {
    selectedPage = newPage;
    notifyListeners();
  }
}