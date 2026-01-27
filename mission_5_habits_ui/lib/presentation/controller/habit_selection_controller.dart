import 'package:flutter/foundation.dart';

// Controller for habit selection validation
class HabitSelectionController extends ChangeNotifier {
  final Set<String> _selectedHabits = {};

  Set<String> get selectedHabits => Set.unmodifiable(_selectedHabits);

  // Whether at least one habit is selected
  bool get hasSelection => _selectedHabits.isNotEmpty;

  // Whether the user can proceed (same as hasSelection)
  bool get canProceed => hasSelection;

  // Check if a specific habit is selected
  bool isSelected(String habitId) => _selectedHabits.contains(habitId);

  // Toggle a habit selection
  void toggleHabit(String habitId) {
    if (_selectedHabits.contains(habitId)) {
      _selectedHabits.remove(habitId);
    } else {
      _selectedHabits.add(habitId);
    }
    notifyListeners();
  }

  // Clear all selections
  void clearSelections() {
    _selectedHabits.clear();
    notifyListeners();
  }
}
