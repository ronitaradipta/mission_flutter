import 'package:json_annotation/json_annotation.dart';

part 'daily_record.g.dart';

@JsonSerializable()
class DailyRecord {
  DateTime date;
  bool isCompleted;

  DailyRecord({required this.date, required this.isCompleted});

  factory DailyRecord.fromJson(Map<String, dynamic> json) =>
      _$DailyRecordFromJson(json);
  Map<String, dynamic> toJson() => _$DailyRecordToJson(this);
}
