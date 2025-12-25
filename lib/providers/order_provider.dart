import 'dart:async';
import 'package:flutter/material.dart';
import '../models/order.dart';
import '../services/firestore_service.dart';
import 'product_provider.dart';

class OrderProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  final ProductProvider _productProvider;
  final String? _userId;

  List<OrderModel> _orders = [];
  StreamSubscription? _ordersSubscription;

  OrderProvider(this._productProvider, this._userId) {
    if (_userId != null) {
      _listenToOrders();
    }
  }

  @override
  void dispose() {
    _ordersSubscription?.cancel();
    super.dispose();
  }

  List<OrderModel> get orders => _orders;

  void _listenToOrders() {
    _ordersSubscription = _firestoreService.getOrdersStream(_userId!).listen((
      snapshot,
    ) {
      _orders = snapshot.docs.map((doc) {
        return OrderModel.fromSnapshot(doc, _productProvider.products);
      }).toList();
      notifyListeners();
    });
  }

  Future<void> placeOrder({
    required List<OrderItem> items,
    required double subtotal,
    required double shippingCost,
    required double totalAmount,
  }) async {
    if (_userId == null) return;

    final order = OrderModel(
      id: '', // Firestore will generate this
      userId: _userId,
      items: items,
      subtotal: subtotal,
      shippingCost: shippingCost,
      totalAmount: totalAmount,
      status: 'On the way',
      timestamp: DateTime.now(),
    );

    await _firestoreService.placeOrder(_userId, order.toJson());
  }
}
