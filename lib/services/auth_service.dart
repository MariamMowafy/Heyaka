import 'dart:convert';
import 'package:flutter/services.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();

  factory AuthService() {
    return _instance;
  }

  AuthService._internal();

  String? _adminToken;

  Future<bool> loginAdmin(String username, String password) async {
    try {
      final String jsonString =
          await rootBundle.loadString('assets/data/admin_credentials.json');
      final Map<String, dynamic> credentials = jsonDecode(jsonString);

      if (credentials['username'] == username &&
          credentials['password'] == password) {
        _adminToken = 'admin_token_${DateTime.now().millisecondsSinceEpoch}';
        return true;
      }
      return false;
    } catch (e) {
      throw Exception('Failed to authenticate: $e');
    }
  }

  bool isAdminLoggedIn() {
    return _adminToken != null;
  }

  void logoutAdmin() {
    _adminToken = null;
  }

  String? getAdminToken() {
    return _adminToken;
  }
}
