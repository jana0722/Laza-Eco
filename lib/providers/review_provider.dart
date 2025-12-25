import 'package:flutter/material.dart';
import '../models/review.dart';
import '../services/firestore_service.dart';

class ReviewProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  List<Review> _reviews = [];
  bool _isLoading = false;

  List<Review> get reviews => _reviews;
  bool get isLoading => _isLoading;

  Stream<List<Review>> getReviewsStream(String productId) {
    return _firestoreService.getReviewsStream(productId).map((snapshot) {
      final reviews = snapshot.docs.map((doc) {
        return Review.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();

      // Sort in memory: newest first
      reviews.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      return reviews;
    });
  }

  Future<void> addReview(Review review) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _firestoreService.addReview(review.toMap());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  double getAverageRating(List<Review> reviews) {
    if (reviews.isEmpty) return 0.0;
    double sum = reviews.fold(0.0, (acc, review) => acc + review.rating);
    return double.parse((sum / reviews.length).toStringAsFixed(1));
  }
}
