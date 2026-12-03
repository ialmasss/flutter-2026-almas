import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel extends ChangeNotifier {
  SettingsModel(this._prefs);

  final SharedPreferencesAsync _prefs;
  static const _darkKey = 'dark_mode';
  bool _darkMode = false;

  bool get darkMode => _darkMode;

  Future<void> load() async {
    _darkMode = await _prefs.getBool(_darkKey) ?? false;
    notifyListeners();
  }

  Future<void> toggleDarkMode(bool value) async {
    _darkMode = value;
    await _prefs.setBool(_darkKey, value);
    notifyListeners();
  }
}
