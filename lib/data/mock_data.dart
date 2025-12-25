import '../models/product.dart';

class MockData {
  static final List<Product> products = [
    Product(
      id: '1',
      name: 'Nike Sportswear Club Fleece',
      description:
          'The Nike Sportswear Club Fleece Hoodie combines soft fabric with simple street style that\'s versatile enough for everyday use. With a full zip that goes to the chin, it acts as the perfect extra layer on a chilly day.',
      price: 99.00,
      imageUrl:
          'https://static.nike.com/a/images/t_PDP_1280_v1/f_auto,q_auto:eco/cb206277-c917-4f60-918d-29007f382a39/sportswear-club-fleece-full-zip-hoodie-qV5n31.png', // Placeholder URL
      brand: 'Nike',
    ),
    Product(
      id: '2',
      name: 'Trail Running Jacket Nike Windrunner',
      description:
          'The Nike Windrunner Jacket is updated with water-repellent materials and a packable design. Vent details at the back and at the chevron help keep you cool when your run heats up.',
      price: 120.50,
      imageUrl:
          'https://static.nike.com/a/images/t_PDP_1280_v1/f_auto,q_auto:eco/36fe6-5ef1-4b16-a19e-566b72183421/windrunner-mens-running-jacket-555x1b.png', // Placeholder URL
      brand: 'Nike',
    ),
    Product(
      id: '3',
      name: 'Training Top Nike Pro',
      description:
          'The Nike Pro Top hugs you in a lightweight layer of sweat-wicking fabric to help keep you feeling dry and supported from your first set to your last. High-stretch fabric lets you move freely.',
      price: 45.00,
      imageUrl:
          'https://static.nike.com/a/images/t_PDP_1280_v1/f_auto,q_auto:eco/d395029e-2244-426b-8777-6e695fa500e3/pro-dri-fit-mens-tight-fit-short-sleeve-top-l8j20k.png', // Placeholder URL
      brand: 'Nike',
    ),
    Product(
      id: '4',
      name: 'Vans Old Skool',
      description:
          'The Old Skool, the Vans classic skate shoe and first to bare the iconic sidestripe, is a low top lace-up featuring sturdy canvas and suede uppers, re-enforced toe caps to withstand repeated wear, padded collars for support and flexibility, and signature rubber waffle outsoles.',
      price: 65.00,
      imageUrl:
          'https://images.vans.com/is/image/Vans/VN000D3HY28-HERO', // Placeholder URL
      brand: 'Vans',
    ),
  ];
}
