class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String brand;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.brand,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    // Platzi returns 'images' as a list of strings
    String img = '';
    if (json['images'] != null && (json['images'] as List).isNotEmpty) {
      img = (json['images'] as List).first.toString();
      // Cleanup strange characters in some Platzi images
      if (img.startsWith('["')) {
        img = img.replaceAll('["', '').replaceAll('"]', '');
      }
    }

    // Assign brand based on ID to populate specific brands for the demo
    // This allows the "Choose Brand" section to function with diverse API items
    final List<String> availableBrands = ['Adidas', 'Nike', 'Fila', 'Puma'];
    final int productId = int.tryParse(json['id'].toString()) ?? 0;
    final String assignedBrand =
        availableBrands[productId % availableBrands.length];

    return Product(
      id: json['id'].toString(), // Convert int to String
      name: json['title'] ?? 'No Name',
      description: json['description'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: img,
      brand: assignedBrand,
    );
  }
}
