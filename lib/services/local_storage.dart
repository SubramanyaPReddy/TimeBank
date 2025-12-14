import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/activity.dart';

class LocalStorageService {
  /// Key format: activities_YYYY-MM-DD
  static String _keyForDate(String date) => "activities_$date";

  static Future<void> saveActivity(
      String date, Activity activity) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _keyForDate(date);

    final existing = prefs.getStringList(key) ?? [];
    existing.add(jsonEncode(activity.toJson()));

    await prefs.setStringList(key, existing);
  }

  static Future<List<Activity>> getActivities(String date) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _keyForDate(date);

    final data = prefs.getStringList(key) ?? [];
    return data
        .map((e) => Activity.fromJson(jsonDecode(e)))
        .toList();
  }
}
