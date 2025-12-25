import 'dart:async';
import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/firestore_service.dart';
import 'product_provider.dart';

class CartProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  final ProductProvider _productProvider;
  final String? _userId;

  List<CartItem> _items = [];
  bool _isLoading = false;
  StreamSubscription? _cartSubscription;

  CartProvider(this._productProvider, this._userId) {
    if (_userId != null) {
      _listenToCart();
    }
  }

  @override
  void dispose() {
    _cartSubscription?.cancel();
    super.dispose();
  }

  List<CartItem> get items => _items;
  double get totalAmount =>
      _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  bool get isLoading => _isLoading;

  void _listenToCart() {
    _cartSubscription = _firestoreService.getCartStream(_userId!).listen((
      snapshot,
    ) {
      _items = snapshot.docs
          .map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            final productId = data['productId'] as String;
            final quantity = data['quantity'] as int;

            final product = _productProvider.findById(productId);
            if (product != null) {
              return CartItem(product: product, quantity: quantity);
            }
            return null;
          })
          .whereType<CartItem>()
          .toList();
      notifyListeners();
    });
  }

  Future<void> addToCart(Product product) async {
    final uid = _userId;
    if (uid == null) return;
    await _firestoreService.addToCart(uid, product.id, 1);
  }

  Future<void> removeFromCart(String productId) async {
    final uid = _userId;
    if (uid == null) return;
    await _firestoreService.removeFromCart(uid, productId);
  }

  Future<void> updateQuantity(String productId, int quantity) async {
    final uid = _userId;
    if (uid == null) return;
    await _firestoreService.updateCartQuantity(uid, productId, quantity);
  }

  Future<void> clearCart() async {
    final uid = _userId;
    if (uid == null) return;
    await _firestoreService.clearCart(uid);
  }
}
