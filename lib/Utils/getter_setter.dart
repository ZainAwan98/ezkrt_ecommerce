import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  static final SharedPreferencesService _instance =
      SharedPreferencesService._internal();
  factory SharedPreferencesService() {
    return _instance;
  }

  SharedPreferencesService._internal();
  SharedPreferences? _prefs;
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Add methods for getting and setting values in SharedPreferences
  String getString(String key) {
    return _prefs!.getString(key) ?? '';
  }

  Future<bool> setString(String key, String value) {
    return _prefs!.setString(key, value);
  }

  Future<bool> removeString(String key) {
    try {
      return _prefs!.remove(key);
    } catch (e) {
      log(e.toString());
    }
    _prefs!.reload();
    return _prefs!.remove(key);
  }

  reload() {
    return _prefs!.reload();
  }
}
