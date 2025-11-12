import 'package:flutter/material.dart';
import '../models/review.dart';
import '../services/review_service.dart';

class ReviewProvider extends ChangeNotifier {
  final ReviewService _reviewService = ReviewService();

  List<Review> _reviews = [];
  List<Review> _productReviews = [];
  bool _isLoading = false;
  String? _error;

  List<Review> get reviews => _reviews;
  List<Review> get productReviews => _productReviews;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadReviews() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _reviews = await _reviewService.getReviews();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadProductReviews(String productId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _productReviews =
          await _reviewService.getProductReviews(productId);
      _error = null;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addReview(Review review) async {
    try {
      await _reviewService.addReview(review);
      _reviews.add(review);
      _productReviews.add(review);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
  }
}
