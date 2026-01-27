import 'package:flutter/material.dart';

enum ReminderPeriod { morning, noon, evening }

/// Extension to provide centralized time and label definitions for ReminderPeriod
extension ReminderPeriodExtension on ReminderPeriod {
  String get time {
    switch (this) {
      case ReminderPeriod.morning:
        return '7:00 AM';
      case ReminderPeriod.noon:
        return '1:00 PM';
      case ReminderPeriod.evening:
        return '7:00 PM';
    }
  }

  String get label {
    switch (this) {
      case ReminderPeriod.morning:
        return 'Morning';
      case ReminderPeriod.noon:
        return 'Noon';
      case ReminderPeriod.evening:
        return 'Evening';
    }
  }

  String get id => name;

  static ReminderPeriod? fromId(String? id) {
    switch (id) {
      case 'morning':
        return ReminderPeriod.morning;
      case 'noon':
        return ReminderPeriod.noon;
      case 'evening':
        return ReminderPeriod.evening;
      default:
        return null;
    }
  }
}

class Habit {
  final String id;
  final String name;
  final IconData icon;
  bool isCompleted;
  final String? completionTime;
  final ReminderPeriod? reminderPeriod;
  final DateTime? targetDate;

  Habit({
    required this.id,
    required this.name,
    required this.icon,
    this.isCompleted = false,
    this.completionTime,
    this.reminderPeriod,
    this.targetDate,
  });

  /// Convert Habit to JSON map for SharedPreferences storage
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'iconCodePoint': icon.codePoint,
    'isCompleted': isCompleted,
    'completionTime': completionTime,
    'reminderPeriod': reminderPeriod?.name,
    'targetDate': targetDate?.toIso8601String(),
  };

  /// Create Habit from JSON map
  factory Habit.fromJson(Map<String, dynamic> json) => Habit(
    id: json['id'] as String,
    name: json['name'] as String,
    icon: IconData(json['iconCodePoint'] as int, fontFamily: 'MaterialIcons'),
    isCompleted: json['isCompleted'] as bool? ?? false,
    completionTime: json['completionTime'] as String?,
    reminderPeriod: ReminderPeriodExtension.fromId(
      json['reminderPeriod'] as String?,
    ),
    targetDate: json['targetDate'] != null
        ? DateTime.parse(json['targetDate'] as String)
        : null,
  );

  /// Create a copy of the habit with optional field updates
  Habit copyWith({
    String? id,
    String? name,
    IconData? icon,
    bool? isCompleted,
    String? completionTime,
    ReminderPeriod? reminderPeriod,
    DateTime? targetDate,
  }) {
    return Habit(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      isCompleted: isCompleted ?? this.isCompleted,
      completionTime: completionTime ?? this.completionTime,
      reminderPeriod: reminderPeriod ?? this.reminderPeriod,
      targetDate: targetDate ?? this.targetDate,
    );
  }
}
