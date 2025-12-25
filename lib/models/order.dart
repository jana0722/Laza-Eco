import 'package:cloud_firestore/cloud_firestore.dart';
import 'product.dart';

class OrderItem {
  final Product product;
  final int quantity;

  OrderItem({required this.product, required this.quantity});

  Map<String, dynamic> toJson() {
    return {
      'productId': product.id,
      'quantity': quantity,
      'priceAtPurchase': product.price,
    };
  }
}

class OrderModel {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final double subtotal;
  final double shippingCost;
  final double totalAmount;
  final String status;
  final DateTime timestamp;

  OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.shippingCost,
    required this.totalAmount,
    required this.status,
    required this.timestamp,
  });

  factory OrderModel.fromSnapshot(
    DocumentSnapshot doc,
    List<Product> products,
  ) {
    final data = doc.data() as Map<String, dynamic>;
    final itemsData = (data['items'] as List?) ?? [];

    final List<OrderItem> items = itemsData.map((item) {
      final productId = item['productId'] as String;
      final quantity = item['quantity'] as int;
      final product = products.firstWhere(
        (p) => p.id == productId,
        orElse: () => Product(
          id: productId,
          name: 'Unknown Product',
          description: '',
          price: (item['priceAtPurchase'] as num?)?.toDouble() ?? 0.0,
          imageUrl: '',
          brand: '',
        ),
      );
      return OrderItem(product: product, quantity: quantity);
    }).toList();

    return OrderModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      items: items,
      subtotal: (data['subtotal'] as num?)?.toDouble() ?? 0.0,
      shippingCost: (data['shippingCost'] as num?)?.toDouble() ?? 0.0,
      totalAmount: (data['totalAmount'] as num?)?.toDouble() ?? 0.0,
      status: data['status'] ?? 'On the way',
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'shippingCost': shippingCost,
      'totalAmount': totalAmount,
      'status': status,
      'timestamp': FieldValue.serverTimestamp(),
    };
  }
}
