import 'dart:async';
import 'package:flutter/material.dart';
import '../models/address.dart';
import '../services/firestore_service.dart';

class AddressProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  List<Address> _addresses = [];
  bool _isLoading = false;

  List<Address> get addresses => _addresses;
  bool get isLoading => _isLoading;
  StreamSubscription? _addressSubscription;

  Address? get primaryAddress {
    try {
      return _addresses.firstWhere((a) => a.isPrimary);
    } catch (_) {
      return _addresses.isNotEmpty ? _addresses.first : null;
    }
  }

  @override
  void dispose() {
    _addressSubscription?.cancel();
    super.dispose();
  }

  void fetchAddresses(String userId) {
    _addressSubscription?.cancel();
    _addressSubscription = _firestoreService.getAddressesStream(userId).listen((
      snapshot,
    ) {
      _addresses = snapshot.docs.map((doc) {
        return Address.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
      notifyListeners();
    });
  }

  Future<void> saveAddress(String userId, Address address) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _firestoreService.saveAddress(userId, address.toMap());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
