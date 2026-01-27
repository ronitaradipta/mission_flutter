import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Provider for managing user authentication/session state
class AuthProvider extends ChangeNotifier {
  static const String _loginKey = 'is_logged_in';

  bool _isLoggedIn = false;
  bool _isLoading = true;

  // Whether the user is currently logged in
  bool get isLoggedIn => _isLoggedIn;

  // Whether the auth state is still loading from storage
  bool get isLoading => _isLoading;

  AuthProvider() {
    _loadLoginState();
  }

  // Load login state from SharedPreferences
  Future<void> _loadLoginState() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool(_loginKey) ?? false;
    _isLoading = false;
    notifyListeners();
  }

  // Mark the user as logged in and persist to storage
  Future<void> login() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loginKey, true);
    _isLoggedIn = true;
    notifyListeners();
  }

  // Mark the user as logged out and persist to storage
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loginKey, false);
    _isLoggedIn = false;
    notifyListeners();
  }
}
