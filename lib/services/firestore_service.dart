import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Cart Methods
  Stream<QuerySnapshot> getCartStream(String userId) {
    return _db.collection('carts').doc(userId).collection('items').snapshots();
  }

  Future<void> addToCart(String userId, String productId, int quantity) async {
    final cartRef = _db
        .collection('carts')
        .doc(userId)
        .collection('items')
        .doc(productId);
    await cartRef.set({
      'productId':
          productId, // We only store ID, detail must be fetched or cached
      'quantity': FieldValue.increment(quantity),
    }, SetOptions(merge: true));
  }

  Future<void> updateCartQuantity(
    String userId,
    String productId,
    int quantity,
  ) async {
    final cartRef = _db
        .collection('carts')
        .doc(userId)
        .collection('items')
        .doc(productId);
    if (quantity <= 0) {
      await cartRef.delete();
    } else {
      await cartRef.update({'quantity': quantity});
    }
  }

  Future<void> removeFromCart(String userId, String productId) async {
    await _db
        .collection('carts')
        .doc(userId)
        .collection('items')
        .doc(productId)
        .delete();
  }

  Future<void> clearCart(String userId) async {
    final batch = _db.batch();
    final items = await _db
        .collection('carts')
        .doc(userId)
        .collection('items')
        .get();
    for (var doc in items.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  // Favorites Methods
  Stream<QuerySnapshot> getFavoritesStream(String userId) {
    return _db
        .collection('favorites')
        .doc(userId)
        .collection('items')
        .snapshots();
  }

  Future<void> toggleFavorite(String userId, String productId) async {
    final favRef = _db
        .collection('favorites')
        .doc(userId)
        .collection('items')
        .doc(productId);
    final doc = await favRef.get();
    if (doc.exists) {
      await favRef.delete();
    } else {
      await favRef.set({
        'productId': productId,
        'addedAt': FieldValue.serverTimestamp(),
      });
    }
  }

  // Review Methods
  Stream<QuerySnapshot> getReviewsStream(String productId) {
    return _db
        .collection('reviews')
        .where('productId', isEqualTo: productId)
        .snapshots();
  }

  Future<void> addReview(Map<String, dynamic> reviewData) async {
    await _db.collection('reviews').add(reviewData);
  }

  // Address Methods
  Stream<QuerySnapshot> getAddressesStream(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('addresses')
        .snapshots();
  }

  Future<void> saveAddress(
    String userId,
    Map<String, dynamic> addressData,
  ) async {
    // If saving as primary, unset other primaries first
    if (addressData['isPrimary'] == true) {
      final others = await _db
          .collection('users')
          .doc(userId)
          .collection('addresses')
          .where('isPrimary', isEqualTo: true)
          .get();

      final batch = _db.batch();
      for (var doc in others.docs) {
        batch.update(doc.reference, {'isPrimary': false});
      }
      await batch.commit();
    }

    await _db
        .collection('users')
        .doc(userId)
        .collection('addresses')
        .add(addressData);
  }

  // Payment Card Methods
  Stream<QuerySnapshot> getPaymentCardsStream(String userId) {
    return _db.collection('users').doc(userId).collection('cards').snapshots();
  }

  Future<void> savePaymentCard(
    String userId,
    Map<String, dynamic> cardData,
  ) async {
    // If saving as primary, unset other primaries first
    if (cardData['isPrimary'] == true) {
      final others = await _db
          .collection('users')
          .doc(userId)
          .collection('cards')
          .where('isPrimary', isEqualTo: true)
          .get();

      final batch = _db.batch();
      for (var doc in others.docs) {
        batch.update(doc.reference, {'isPrimary': false});
      }
      await batch.commit();
    }

    await _db.collection('users').doc(userId).collection('cards').add(cardData);
  }

  // Order Methods
  Stream<QuerySnapshot> getOrdersStream(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('orders')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Future<void> placeOrder(String userId, Map<String, dynamic> orderData) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('orders')
        .add(orderData);
  }
}
