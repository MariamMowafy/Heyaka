import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/review.dart';

class ReviewService {
  static final ReviewService _instance = ReviewService._internal();

  factory ReviewService() {
    return _instance;
  }

  ReviewService._internal();

  List<Review>? _cachedReviews;

  Future<List<Review>> getReviews() async {
    if (_cachedReviews != null) {
      return _cachedReviews!;
    }

    try {
      final String jsonString =
          await rootBundle.loadString('assets/data/reviews.json');
      final List<dynamic> jsonData = jsonDecode(jsonString);
      _cachedReviews = jsonData.map((item) => Review.fromJson(item)).toList();
      return _cachedReviews!;
    } catch (e) {
      throw Exception('Failed to load reviews: $e');
    }
  }

  Future<List<Review>> getProductReviews(String productId) async {
    final reviews = await getReviews();
    return reviews.where((review) => review.productId == productId).toList();
  }

  Future<void> addReview(Review review) async {
    _cachedReviews?.add(review);
  }
}
