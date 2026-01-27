import 'package:flutter/foundation.dart';
import 'package:mission_5_habits_ui/utils/validators.dart';

// Controller for registration form validation
class RegisterController extends ChangeNotifier {
  String _fullName = '';
  String _email = '';
  String _mobile = '';
  String _password = '';
  String _confirmPassword = '';

  // Getters
  String get fullName => _fullName;
  String get email => _email;
  String get mobile => _mobile;
  String get password => _password;
  String get confirmPassword => _confirmPassword;

  // Check if entire form is valid
  bool get isValid =>
      isFullNameValid &&
      isEmailValid &&
      isMobileValid &&
      isPasswordValid &&
      isConfirmPasswordValid;

  // Individual field validations using shared Validators
  bool get isFullNameValid => _fullName.isNotEmpty;
  bool get isEmailValid => Validators.isValidEmail(_email);
  bool get isMobileValid => Validators.isValidMobile(_mobile);
  bool get isPasswordValid => Validators.isValidPassword(_password);
  bool get isConfirmPasswordValid =>
      _confirmPassword.isNotEmpty && _confirmPassword == _password;

  // Validation error messages using shared Validators
  String? get fullNameError =>
      Validators.validateRequired(_fullName, 'Full name');
  String? get emailError => Validators.validateEmail(_email);
  String? get mobileError => Validators.validateMobile(_mobile);
  String? get passwordError => Validators.validatePassword(_password);
  String? get confirmPasswordError =>
      Validators.validateConfirmPassword(_confirmPassword, _password);

  // Setters
  void setFullName(String value) {
    _fullName = value.trim();
    notifyListeners();
  }

  void setEmail(String value) {
    _email = value.trim();
    notifyListeners();
  }

  void setMobile(String value) {
    _mobile = value.trim();
    notifyListeners();
  }

  void setPassword(String value) {
    _password = value;
    notifyListeners();
  }

  void setConfirmPassword(String value) {
    _confirmPassword = value;
    notifyListeners();
  }
}
