import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/user_service.dart';

class UserProvider extends ChangeNotifier {
  final UserService _userService = UserService();

  User? _currentUser;

  User? get currentUser {
    _currentUser ??= _userService.getCurrentUser();
    return _currentUser;
  }

  void updateUser(User user) {
    _userService.updateUser(user);
    _currentUser = user;
    notifyListeners();
  }

  void addToWishlist(String productId) {
    _userService.addToWishlist(productId);
    _currentUser = _userService.getCurrentUser();
    notifyListeners();
  }

  void removeFromWishlist(String productId) {
    _userService.removeFromWishlist(productId);
    _currentUser = _userService.getCurrentUser();
    notifyListeners();
  }

  bool isInWishlist(String productId) {
    return _userService.isInWishlist(productId);
  }
}
