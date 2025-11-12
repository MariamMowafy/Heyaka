import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../services/cart_service.dart';

class CartProvider extends ChangeNotifier {
  final CartService _cartService = CartService();

  List<CartItem> get cart => _cartService.getCart();

  void addToCart(CartItem item) {
    _cartService.addToCart(item);
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cartService.removeFromCart(productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    _cartService.updateQuantity(productId, quantity);
    notifyListeners();
  }

  void clearCart() {
    _cartService.clearCart();
    notifyListeners();
  }

  double getCartTotal() {
    return _cartService.getCartTotal();
  }

  int getCartCount() {
    return _cartService.getCartCount();
  }
}
