import 'dart:async';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/payment_card.dart';
import '../services/firestore_service.dart';

class PaymentProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  List<PaymentCard> _cards = [];
  bool _isLoading = false;
  int _selectedCardIndex = 0;

  List<PaymentCard> get cards => _cards;
  bool get isLoading => _isLoading;
  int get selectedCardIndex => _selectedCardIndex;

  PaymentCard? get selectedCard =>
      _cards.isNotEmpty ? _cards[_selectedCardIndex] : null;

  StreamSubscription<QuerySnapshot>? _cardsSubscription;
  String? _currentUserId;

  void fetchCards(String userId) {
    if (_currentUserId == userId && _cardsSubscription != null) return;

    _currentUserId = userId;
    _cardsSubscription?.cancel();

    _isLoading = true;
    notifyListeners();

    _cardsSubscription = _firestoreService
        .getPaymentCardsStream(userId)
        .listen(
          (snapshot) {
            _cards = snapshot.docs.map((doc) {
              return PaymentCard.fromMap(
                doc.id,
                doc.data() as Map<String, dynamic>,
              );
            }).toList();
            _isLoading = false;

            // Select the primary card by default if no index is set or if index is invalid
            if (_selectedCardIndex >= _cards.length) {
              _selectedCardIndex = 0;
            } else if (_cards.isNotEmpty && _selectedCardIndex == 0) {
              // Try to find the primary card
              final primaryIndex = _cards.indexWhere((c) => c.isPrimary);
              if (primaryIndex != -1) {
                _selectedCardIndex = primaryIndex;
              }
            }

            notifyListeners();
          },
          onError: (Object e) {
            print('Error fetching cards: $e');
            _isLoading = false;
            notifyListeners();
          },
        );
  }

  @override
  void dispose() {
    _cardsSubscription?.cancel();
    super.dispose();
  }

  void clearCards() {
    _cards = [];
    _currentUserId = null;
    _cardsSubscription?.cancel();
    _cardsSubscription = null;
    _selectedCardIndex = 0;
    notifyListeners();
  }

  void setSelectedCardIndex(int index) {
    _selectedCardIndex = index;
    notifyListeners();
  }

  Future<void> saveCard(String userId, PaymentCard card) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _firestoreService.savePaymentCard(userId, card.toMap());
    } catch (e) {
      print('Error saving card: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
