import 'dart:convert';

import 'package:mission_5_habits_ui/domain/entities/habit.dart';
import 'package:mission_5_habits_ui/domain/repositories/habit_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HabitRepositoryImpl implements HabitRepository {
  static const String _habitsKey = 'habits_data';

  // Singleton instance
  static final HabitRepositoryImpl _instance = HabitRepositoryImpl._internal();

  // Private constructor
  HabitRepositoryImpl._internal();

  // Factory constructor
  factory HabitRepositoryImpl() {
    return _instance;
  }

  // In-memory storage (synced with SharedPreferences)
  final List<Habit> _habits = [];
  bool _isLoaded = false;

  /// Load habits from SharedPreferences
  @override
  Future<void> loadFromStorage() async {
    if (_isLoaded) return;

    final prefs = await SharedPreferences.getInstance();
    final habitsJson = prefs.getString(_habitsKey);

    if (habitsJson != null) {
      final List<dynamic> habitsList = jsonDecode(habitsJson) as List<dynamic>;
      _habits.clear();
      _habits.addAll(
        habitsList.map((json) => Habit.fromJson(json as Map<String, dynamic>)),
      );
    }
    _isLoaded = true;
  }

  /// Save habits to SharedPreferences
  Future<void> _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final habitsJson = jsonEncode(_habits.map((h) => h.toJson()).toList());
    await prefs.setString(_habitsKey, habitsJson);
  }

  @override
  Future<List<Habit>> getHabits() async {
    await loadFromStorage();
    return List.from(_habits);
  }

  @override
  Future<List<Habit>> getHabitsByDate(DateTime date) async {
    await loadFromStorage();
    return _habits.where((habit) {
      if (habit.targetDate == null) return false;
      return habit.targetDate!.year == date.year &&
          habit.targetDate!.month == date.month &&
          habit.targetDate!.day == date.day;
    }).toList();
  }

  @override
  Future<Habit?> getHabitById(String id) async {
    await loadFromStorage();
    try {
      return _habits.firstWhere((h) => h.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> addHabit(Habit habit) async {
    await loadFromStorage();
    _habits.add(habit);
    await _saveToStorage();
  }

  @override
  Future<void> updateHabit(Habit habit) async {
    await loadFromStorage();
    final index = _habits.indexWhere((h) => h.id == habit.id);
    if (index != -1) {
      _habits[index] = habit;
      await _saveToStorage();
    }
  }

  @override
  Future<void> deleteHabit(String id) async {
    await loadFromStorage();
    _habits.removeWhere((h) => h.id == id);
    await _saveToStorage();
  }
}
