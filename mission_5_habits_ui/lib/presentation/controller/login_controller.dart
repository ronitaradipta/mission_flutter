import 'package:flutter/foundation.dart';
import 'package:mission_5_habits_ui/utils/validators.dart';

// Controller for login form validation
class LoginController extends ChangeNotifier {
  String _email = '';

  String get email => _email;

  // Whether the email is valid (non-empty and valid format)
  bool get isValid => Validators.isValidEmail(_email);

  // Get email validation error message (null if valid)
  String? get emailError => Validators.validateEmail(_email);

  // Update email and notify listeners
  void setEmail(String value) {
    _email = value.trim();
    notifyListeners();
  }
}
