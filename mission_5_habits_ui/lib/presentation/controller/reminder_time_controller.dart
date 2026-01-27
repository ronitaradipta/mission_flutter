import 'package:flutter/foundation.dart';

// Controller for reminder time selection validation
class ReminderTimeController extends ChangeNotifier {
  String? _selectedTime;

  String? get selectedTime => _selectedTime;

  // Whether a time is selected
  bool get hasSelection => _selectedTime != null;

  // Whether the user can proceed (same as hasSelection)
  bool get canProceed => hasSelection;

  // Select a time option
  void selectTime(String timeId) {
    _selectedTime = timeId;
    notifyListeners();
  }

  // Clear the selection
  void clearSelection() {
    _selectedTime = null;
    notifyListeners();
  }
}
