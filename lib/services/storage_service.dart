import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/habit.dart';

class StorageService {
  static const String _key = 'habits_data';

  // SIMPAN LIST HABIT
  static Future<void> saveHabits(List<Habit> habits) async {
    final prefs = await SharedPreferences.getInstance();

    // Habit → Map → JSON String
    List<String> jsonList =
    habits.map((habit) => jsonEncode(habit.toJson())).toList();

    await prefs.setStringList(_key, jsonList);
  }

  // AMBIL LIST HABIT
  static Future<List<Habit>> getHabits() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? jsonList = prefs.getStringList(_key);

    if (jsonList == null) return [];

    // JSON String → Map → Habit
    return jsonList
        .map((json) => Habit.fromJson(jsonDecode(json)))
        .toList();
  }
}
