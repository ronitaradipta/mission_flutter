import '../models/habit.dart';
import '../models/daily_record.dart';

void main() {
  // === Test Habit Class ===
  print('\n=== Testing Habit Class ===');

  // 1. Create a Habit object
  final marathon5Km = Habit(
    name: "Marathon 5 Km",
    frequency: "Setiap Hari",
    target: 30,
    color: "Biru",
  );

  // 2. Convert to JSON and print
  final habitJson = marathon5Km.toJson();
  print('\nHabit as JSON:');
  print(habitJson);

  // 3. Convert back from JSON using fromJson()
  final habitFromJson = Habit.fromJson(habitJson);

  // 4. Print the habit name to verify
  print('\nHabit name after fromJson(): ${habitFromJson.name}');
  print('Verification successful: ${habitFromJson.name == marathon5Km.name}');

  // === Test DailyRecord Class ===
  print('\n=== Testing DailyRecord Class ===');

  // 1. Create a DailyRecord object
  final todayRecord = DailyRecord(
    date: DateTime(2026, 1, 16),
    isCompleted: true,
  );

  // 2. Convert to JSON and print
  final recordJson = todayRecord.toJson();
  print('\nDailyRecord as JSON:');
  print(recordJson);

  // 3. Convert back from JSON using fromJson()
  final recordFromJson = DailyRecord.fromJson(recordJson);

  // 4. Print properties to verify
  print('\nDailyRecord date after fromJson(): ${recordFromJson.date}');
  print(
    'DailyRecord isCompleted after fromJson(): ${recordFromJson.isCompleted}',
  );
  print(
    'Verification successful: ${recordFromJson.isCompleted == todayRecord.isCompleted}',
  );

  print('\n=== All Tests Completed Successfully! ===\n');
}
