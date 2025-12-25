enum CardType { visa, mastercard, paypal, bank }

class PaymentCard {
  final String id;
  final String ownerName;
  final String cardNumber;
  final String expDate;
  final String cvv;
  final CardType cardType;
  final double balance;
  final bool isPrimary;

  PaymentCard({
    required this.id,
    required this.ownerName,
    required this.cardNumber,
    required this.expDate,
    required this.cvv,
    required this.cardType,
    this.balance = 0.0,
    this.isPrimary = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'ownerName': ownerName,
      'cardNumber': cardNumber,
      'expDate': expDate,
      'cvv': cvv,
      'cardType': cardType.toString().split('.').last,
      'balance': balance,
      'isPrimary': isPrimary,
    };
  }

  factory PaymentCard.fromMap(String id, Map<String, dynamic> map) {
    return PaymentCard(
      id: id,
      ownerName: map['ownerName'] ?? '',
      cardNumber: map['cardNumber'] ?? '',
      expDate: map['expDate'] ?? '',
      cvv: map['cvv'] ?? '',
      cardType: CardType.values.firstWhere(
        (e) => e.toString().split('.').last == map['cardType'],
        orElse: () => CardType.visa,
      ),
      balance: (map['balance'] ?? 0.0).toDouble(),
      isPrimary: map['isPrimary'] ?? false,
    );
  }
}
