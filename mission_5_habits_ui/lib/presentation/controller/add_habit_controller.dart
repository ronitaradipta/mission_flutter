import 'package:flutter/material.dart';
import 'package:mission_5_habits_ui/domain/entities/habit.dart';
import 'package:mission_5_habits_ui/domain/repositories/habit_repository.dart';

class AddHabitController {
  final HabitRepository repository;

  AddHabitController(this.repository);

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

  // Save method
  Future<void> saveHabit({
    required String name,
    required DateTime date,
    required ReminderPeriod period,
  }) async {
    final habit = Habit(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      icon: Icons.star,
      completionTime: period.time,
      reminderPeriod: period,
      targetDate: date,
    );

    await repository.addHabit(habit);
  }
}
