import 'package:flutter/material.dart';
import '../models/order.dart';
import '../services/order_service.dart';

class OrderProvider extends ChangeNotifier {
  final OrderService _orderService = OrderService();

  List<Order> _allOrders = [];
  List<Order> _userOrders = [];
  bool _isLoading = false;
  String? _error;

  List<Order> get allOrders => _allOrders;
  List<Order> get userOrders => _userOrders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadAllOrders() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _allOrders = await _orderService.getOrders();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadUserOrders(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _userOrders = await _orderService.getUserOrders(userId);
      _error = null;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addOrder(Order order) async {
    try {
      await _orderService.addUserOrder(order);
      _userOrders.add(order);
      _allOrders.add(order);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
  }

  Order? getOrderById(String orderId) {
    try {
      return _allOrders.firstWhere((o) => o.id == orderId);
    } catch (e) {
      return null;
    }
  }
}
