import '../models/user.dart';

class UserService {
  static final UserService _instance = UserService._internal();

  factory UserService() {
    return _instance;
  }

  UserService._internal();

  User? _currentUser;

  void setCurrentUser(User user) {
    _currentUser = user;
  }

  User? getCurrentUser() {
    _currentUser ??= User(
      id: 'user_001',
      email: 'customer@example.com',
      name: 'John Doe',
      addresses: ['123 Main St, Springfield, IL 62701'],
      wishlist: [],
    );
    return _currentUser;
  }

  void updateUser(User user) {
    _currentUser = user;
  }

  void addToWishlist(String productId) {
    final user = getCurrentUser();
    if (user != null && !user.wishlist.contains(productId)) {
      final updatedUser = user.copyWith(
        wishlist: [...user.wishlist, productId],
      );
      setCurrentUser(updatedUser);
    }
  }

  void removeFromWishlist(String productId) {
    final user = getCurrentUser();
    if (user != null) {
      final updatedUser = user.copyWith(
        wishlist: user.wishlist.where((id) => id != productId).toList(),
      );
      setCurrentUser(updatedUser);
    }
  }

  bool isInWishlist(String productId) {
    final user = getCurrentUser();
    return user?.wishlist.contains(productId) ?? false;
  }
}
