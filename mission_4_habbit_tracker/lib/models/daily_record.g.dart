// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyRecord _$DailyRecordFromJson(Map<String, dynamic> json) => DailyRecord(
  date: DateTime.parse(json['date'] as String),
  isCompleted: json['isCompleted'] as bool,
);

Map<String, dynamic> _$DailyRecordToJson(DailyRecord instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'isCompleted': instance.isCompleted,
    };
