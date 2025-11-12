import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isAdminLoggedIn = false;
  bool _isLoading = false;
  String? _error;

  bool get isAdminLoggedIn => _isAdminLoggedIn;
  bool get isLoading => _isLoading;
  String? get error => _error;

  AuthProvider() {
    _isAdminLoggedIn = _authService.isAdminLoggedIn();
  }

  Future<bool> loginAdmin(String username, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final success = await _authService.loginAdmin(username, password);
      _isAdminLoggedIn = success;
      if (!success) {
        _error = 'Invalid credentials';
      }
    } catch (e) {
      _error = e.toString();
      _isAdminLoggedIn = false;
    }

    _isLoading = false;
    notifyListeners();
    return _isAdminLoggedIn;
  }

  void logoutAdmin() {
    _authService.logoutAdmin();
    _isAdminLoggedIn = false;
    _error = null;
    notifyListeners();
  }
}
