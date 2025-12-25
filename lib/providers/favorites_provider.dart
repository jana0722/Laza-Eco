import 'dart:async';
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/firestore_service.dart';
import 'product_provider.dart';

class FavoritesProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  final ProductProvider _productProvider;
  final String? _userId;

  List<Product> _favorites = [];
  StreamSubscription? _favoritesSubscription;

  FavoritesProvider(this._productProvider, this._userId) {
    if (_userId != null) {
      _listenToFavorites();
    }
  }

  @override
  void dispose() {
    _favoritesSubscription?.cancel();
    super.dispose();
  }

  List<Product> get favorites => _favorites;

  void _listenToFavorites() {
    _favoritesSubscription = _firestoreService
        .getFavoritesStream(_userId!)
        .listen((snapshot) {
          _favorites = snapshot.docs
              .map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                final productId = data['productId'] as String;
                return _productProvider.findById(productId);
              })
              .whereType<Product>()
              .toList();
          notifyListeners();
        });
  }

  Future<void> toggleFavorite(Product product) async {
    if (_userId == null) return;
    await _firestoreService.toggleFavorite(_userId!, product.id);
  }

  bool isFavorite(String productId) {
    return _favorites.any((p) => p.id == productId);
  }
}
