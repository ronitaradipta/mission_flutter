// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Habit _$HabitFromJson(Map<String, dynamic> json) => Habit(
  name: json['name'] as String,
  frequency: json['frequency'] as String,
  target: (json['target'] as num).toInt(),
  color: json['color'] as String,
);

Map<String, dynamic> _$HabitToJson(Habit instance) => <String, dynamic>{
  'name': instance.name,
  'frequency': instance.frequency,
  'target': instance.target,
  'color': instance.color,
};
