import 'package:flutter/material.dart';
import 'package:mission_5_habits_ui/domain/entities/habit.dart';
import 'package:mission_5_habits_ui/domain/repositories/habit_repository.dart';

class EditHabitController {
  final HabitRepository repository;

  EditHabitController(this.repository);

  // Validation method
  String? validate({
    required String name,
    required DateTime? date,
    required ReminderPeriod? period,
  }) {
    if (name.trim().isEmpty) {
      return 'Please enter a habit name';
    }
    if (date == null) {
      return 'Please select a date';
    }
    if (period == null) {
      return 'Please select a reminder period';
    }
    return null; // No error
  }

  // Load habit by ID
  Future<Habit?> loadHabit(String id) async {
    return await repository.getHabitById(id);
  }

  // Update habit
  Future<void> updateHabit({
    required String id,
    required String name,
    required DateTime date,
    required ReminderPeriod period,
    required IconData icon,
    required bool isCompleted,
  }) async {
    final habit = Habit(
      id: id,
      name: name,
      icon: icon,
      isCompleted: isCompleted,
      completionTime: period.time,
      reminderPeriod: period,
      targetDate: date,
    );

    await repository.updateHabit(habit);
  }
}
