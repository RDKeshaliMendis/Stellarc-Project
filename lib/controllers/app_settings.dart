import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings extends ChangeNotifier {

  double _fontSize = 16;

  double get fontSize => _fontSize;

  AppSettings() {
    _loadFontSize();
  }

  void updateFontSize(double newSize) async {
    _fontSize = newSize;
    notifyListeners();
    _saveFontSize(newSize);
  }

  Future<void> _saveFontSize(double size) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('fontSize', size);
  }

  Future<void> _loadFontSize() async {
    final prefs = await SharedPreferences.getInstance();
    _fontSize = prefs.getDouble('fontSize') ?? 16;
    notifyListeners();
  }
}