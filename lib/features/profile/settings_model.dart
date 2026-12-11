import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel extends ChangeNotifier {
  SettingsModel(this._prefs);

  final SharedPreferencesAsync _prefs;

  bool _darkMode = false;
  String _defaultFilter = 'All discoveries';
  String? _avatarPath;

  bool get darkMode => _darkMode;
  String get defaultFilter => _defaultFilter;
  String? get avatarPath => _avatarPath;

  Future<void> load() async {
    _darkMode = await _prefs.getBool('dark_mode') ?? false;

    _defaultFilter =
        await _prefs.getString('default_filter') ?? 'All discoveries';

    _avatarPath = await _prefs.getString('avatar_path');

    notifyListeners();
  }

  Future<void> setDarkMode(bool value) async {
    await _prefs.setBool('dark_mode', value);

    _darkMode = value;
    notifyListeners();
  }

  Future<void> setDefaultFilter(String value) async {
    await _prefs.setString('default_filter', value);

    _defaultFilter = value;
    notifyListeners();
  }

  Future<void> setAvatarPath(String? value) async {
    if (value == null) {
      await _prefs.remove('avatar_path');
    } else {
      await _prefs.setString('avatar_path', value);
    }

    _avatarPath = value;
    notifyListeners();
  }
}
