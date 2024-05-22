import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SharePref {
  static String token = "token";
  static String userId = "userId";
  static String userDetailsJson = "userDetailsJson";
}

class PrefManager {
  static read(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return json.decode(prefs.getString(key).toString());
  }

  static save(String key, value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(key, json.encode(value));
  }

  static remove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(key);
  }
}
