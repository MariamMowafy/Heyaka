import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/order.dart';

class OrderService {
  static final OrderService _instance = OrderService._internal();

  factory OrderService() {
    return _instance;
  }

  OrderService._internal();

  List<Order>? _cachedOrders;
  List<Order> _userOrders = [];

  Future<List<Order>> getOrders() async {
    if (_cachedOrders != null) {
      return _cachedOrders!;
    }

    try {
      final String jsonString =
          await rootBundle.loadString('assets/data/orders.json');
      final List<dynamic> jsonData = jsonDecode(jsonString);
      _cachedOrders = jsonData.map((item) => Order.fromJson(item)).toList();
      return _cachedOrders!;
    } catch (e) {
      throw Exception('Failed to load orders: $e');
    }
  }

  Future<List<Order>> getUserOrders(String userId) async {
    final allOrders = await getOrders();
    return allOrders.where((order) => order.userId == userId).toList();
  }

  Future<Order?> getOrderById(String orderId) async {
    final orders = await getOrders();
    try {
      return orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  Future<void> addUserOrder(Order order) async {
    _userOrders.add(order);
    _cachedOrders?.add(order);
  }

  Future<List<Order>> getOrdersByStatus(String status) async {
    final orders = await getOrders();
    return orders.where((order) => order.status == status).toList();
  }
}
