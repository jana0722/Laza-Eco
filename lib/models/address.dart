class Address {
  final String id;
  final String name;
  final String country;
  final String city;
  final String phone;
  final String address;
  final bool isPrimary;

  Address({
    required this.id,
    required this.name,
    required this.country,
    required this.city,
    required this.phone,
    required this.address,
    required this.isPrimary,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'country': country,
      'city': city,
      'phone': phone,
      'address': address,
      'isPrimary': isPrimary,
    };
  }

  factory Address.fromMap(String id, Map<String, dynamic> map) {
    return Address(
      id: id,
      name: map['name'] ?? '',
      country: map['country'] ?? '',
      city: map['city'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? '',
      isPrimary: map['isPrimary'] ?? false,
    );
  }
}
