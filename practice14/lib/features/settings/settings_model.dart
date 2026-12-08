import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel extends ChangeNotifier {
  SettingsModel(this._prefs);

  final SharedPreferencesAsync _prefs;
  static const _darkKey = 'dark_mode';

  /// Debug-only runtime override of the API host (see DevHostTile).
  static const devHostKey = 'dev_api_host';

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

  Future<String?> loadDevHost() => _prefs.getString(devHostKey);

  Future<void> saveDevHost(String? host) async {
    if (host == null || host.trim().isEmpty) {
      await _prefs.remove(devHostKey);
    } else {
      await _prefs.setString(devHostKey, host.trim());
    }
    notifyListeners();
  }
}
