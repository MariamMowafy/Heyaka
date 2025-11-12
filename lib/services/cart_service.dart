import '../models/cart_item.dart';

class CartService {
  static final CartService _instance = CartService._internal();

  factory CartService() {
    return _instance;
  }

  CartService._internal();

  final List<CartItem> _cart = [];

  List<CartItem> getCart() => _cart;

  void addToCart(CartItem item) {
    final existingIndex =
        _cart.indexWhere((i) => i.productId == item.productId);

    if (existingIndex >= 0) {
      _cart[existingIndex] = _cart[existingIndex]
          .copyWith(quantity: _cart[existingIndex].quantity + item.quantity);
    } else {
      _cart.add(item);
    }
  }

  void removeFromCart(String productId) {
    _cart.removeWhere((item) => item.productId == productId);
  }

  void updateQuantity(String productId, int quantity) {
    final index = _cart.indexWhere((i) => i.productId == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _cart.removeAt(index);
      } else {
        _cart[index] = _cart[index].copyWith(quantity: quantity);
      }
    }
  }

  void clearCart() {
    _cart.clear();
  }

  double getCartTotal() {
    return _cart.fold(0, (sum, item) => sum + item.total);
  }

  int getCartCount() {
    return _cart.fold(0, (sum, item) => sum + item.quantity);
  }
}
