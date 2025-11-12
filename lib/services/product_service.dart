import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product.dart';

class ProductService {
  static final ProductService _instance = ProductService._internal();

  factory ProductService() {
    return _instance;
  }

  ProductService._internal();

  List<Product>? _cachedProducts;

  Future<List<Product>> getProducts() async {
    if (_cachedProducts != null) {
      return _cachedProducts!;
    }

    try {
      final String jsonString =
          await rootBundle.loadString('assets/data/products.json');
      final List<dynamic> jsonData = jsonDecode(jsonString);
      _cachedProducts =
          jsonData.map((item) => Product.fromJson(item)).toList();
      return _cachedProducts!;
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  Future<Product?> getProductById(String id) async {
    final products = await getProducts();
    try {
      return products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<List<Product>> getProductsByType(String type) async {
    final products = await getProducts();
    return products.where((product) => product.type == type).toList();
  }

  Future<List<Product>> searchProducts(String query) async {
    final products = await getProducts();
    final lowerQuery = query.toLowerCase();
    return products
        .where((product) =>
            product.name.toLowerCase().contains(lowerQuery) ||
            product.description.toLowerCase().contains(lowerQuery) ||
            product.type.toLowerCase().contains(lowerQuery))
        .toList();
  }

  List<String> getProductTypes(List<Product> products) {
    return products.map((p) => p.type).toSet().toList();
  }
}
