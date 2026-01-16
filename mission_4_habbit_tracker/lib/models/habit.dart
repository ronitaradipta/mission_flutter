import 'package:json_annotation/json_annotation.dart';

part 'habit.g.dart';

@JsonSerializable()
class Habit {
  String name;
  String frequency; // e.g., "Setiap Hari", "Setiap Minggu"
  int target;
  String color; // e.g., hex code or color name

  Habit({
    required this.name,
    required this.frequency,
    required this.target,
    required this.color,
  });

  factory Habit.fromJson(Map<String, dynamic> json) => _$HabitFromJson(json);
  Map<String, dynamic> toJson() => _$HabitToJson(this);
}
