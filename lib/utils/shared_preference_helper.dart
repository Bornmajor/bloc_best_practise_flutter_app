import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceHelper {
  static SharedPreferences? _preferences;

  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static SharedPreferences get instance {
    if (_preferences == null) {
      throw Exception('SharedPreferences not initialized. Call init() first.');
    }
    return _preferences!;
  }

  // Generic helper functions
  // Store a string
  static Future<bool> setString(String key, String value) async => instance.setString(key, value);
  // Store a boolean
  static Future<bool> setBool(String key, bool value) async => instance.setBool(key, value);
  // Store an integer
  static Future<bool> setInt(String key, int value) async => instance.setInt(key, value);
   // Store a JSON object
  static Future<bool> setObject(String key, Map<String, dynamic> value) async => instance.setString(key, json.encode(value));
  // Retrieve a string
  static String? getString(String key) => instance.getString(key);
  // Retrieve a boolean with a default value
  static bool getBool(String key, {bool defaultValue = false}) => instance.getBool(key) ?? defaultValue;
  // Retrieve an integer with a default value
  static int getInt(String key, {int defaultValue = 0}) => instance.getInt(key) ?? defaultValue;
   // Retrieve a JSON object
  static Map<String, dynamic>? getObject(String key) {
    String? jsonString = instance.getString(key);
    if (jsonString != null) {
      return json.decode(jsonString) as Map<String, dynamic>;
    }
    return null;
  }
  // Remove a specific key
  static Future<bool> remove(String key) async => instance.remove(key);
  // Clear all preferences
  static Future<bool> clear() async => instance.clear();

  // Check if a key exists
  static bool containsKey(String key) => instance.containsKey(key);
}
