class Validators {
  Validators._();

  // Email validation regex pattern
  static final RegExp _emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  // Validates an email address
  // Returns null if valid, error message if invalid
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    if (!_emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email';
    }
    return null;
  }

  // Checks if email format is valid
  static bool isValidEmail(String email) {
    if (email.isEmpty) return false;
    return _emailRegex.hasMatch(email);
  }

  // Validates a required field
  // Returns null if valid, error message if invalid
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  // Validates a password field
  // Returns null if valid, error message if invalid
  static String? validatePassword(String? value, {int minLength = 6}) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }

  // Validates password confirmation
  // Returns null if valid, error message if invalid
  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }

  // Validates a mobile number
  // Returns null if valid, error message if invalid
  static String? validateMobile(String? value, {int minDigits = 8}) {
    if (value == null || value.trim().isEmpty) {
      return 'Mobile number is required';
    }
    if (value.trim().length < minDigits) {
      return 'Mobile number must be at least $minDigits digits';
    }
    return null;
  }

  // Checks if mobile number is valid
  static bool isValidMobile(String mobile, {int minDigits = 8}) {
    return mobile.isNotEmpty && mobile.length >= minDigits;
  }

  // Checks if password is valid
  static bool isValidPassword(String password, {int minLength = 6}) {
    return password.length >= minLength;
  }
}
