import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  bool _isDark = true; // start in dark

  bool get isDark => _isDark;

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners(); // rebuild whole app
  }

  ThemeMode currentTheme() => _isDark ? ThemeMode.dark : ThemeMode.light;

  ThemeData themeData() {
    return _isDark
        ? ThemeData.dark(useMaterial3: true).copyWith(
            scaffoldBackgroundColor: Colors.black,
            colorScheme: const ColorScheme.dark(
              primary: Colors.lightGreen,
            ), //searchbar/heart
          )
        : ThemeData.light(useMaterial3: true).copyWith(
            scaffoldBackgroundColor: Colors.white,
            colorScheme: const ColorScheme.light(primary: Colors.lightGreen),
          );
  }
}
