import '../models/category_model.dart';
import '../models/product_model.dart';

class ProductController {
  final List<CategoryModel> categories = const [
    CategoryModel(id: 1, title: 'Electronics', icon: '💻', itemCount: 4),
    CategoryModel(id: 2, title: 'Accessories', icon: '🎧', itemCount: 3),
    CategoryModel(id: 3, title: 'Home Office', icon: '🪑', itemCount: 3),
  ];

  final List<ProductModel> products = const [
    ProductModel(
      id: 1,
      title: 'Falcon X15 Gaming Laptop',
      category: 'Electronics',
      price: 799.99,
      imagePath: 'assets/images/gaming_laptop.png',
      description:
          'A powerful gaming laptop with fast performance, high refresh display, and modern design.',
      rating: 4.8,
      isAvailable: true,
    ),
    ProductModel(
      id: 2,
      title: 'NovaSound Wireless Headset',
      category: 'Accessories',
      price: 59.99,
      imagePath: 'assets/images/headset.png',
      description:
          'Comfortable wireless headset with clear sound and long battery life.',
      rating: 4.5,
      isAvailable: true,
    ),
    ProductModel(
      id: 3,
      title: 'Titan RGB Keyboard',
      category: 'Accessories',
      price: 44.50,
      imagePath: 'assets/images/keyboard.png',
      description:
          'RGB mechanical keyboard designed for fast typing and gaming comfort.',
      rating: 4.7,
      isAvailable: true,
    ),
    ProductModel(
      id: 4,
      title: 'PulseFit Smart Watch',
      category: 'Electronics',
      price: 89.00,
      imagePath: 'assets/images/smart_watch.png',
      description:
          'Smart watch with fitness tracking, notifications, and stylish design.',
      rating: 4.3,
      isAvailable: false,
    ),
    ProductModel(
      id: 5,
      title: 'ComfortMax Office Chair',
      category: 'Home Office',
      price: 120.00,
      imagePath: 'assets/images/office_chair.png',
      description:
          'Ergonomic office chair suitable for long study or work sessions.',
      rating: 4.6,
      isAvailable: true,
    ),
    ProductModel(
      id: 6,
      title: 'BrightDesk LED Lamp',
      category: 'Home Office',
      price: 22.99,
      imagePath: 'assets/images/desk_lamp.png',
      description:
          'Adjustable LED desk lamp with soft lighting for reading and studying.',
      rating: 4.4,
      isAvailable: true,
    ),
  ];

  List<ProductModel> searchProducts(String query) {
    if (query.trim().isEmpty) {
      return products;
    }

    final lowerQuery = query.toLowerCase();

    return products.where((product) {
      return product.title.toLowerCase().contains(lowerQuery) ||
          product.category.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  List<ProductModel> getProductsByCategory(String category) {
    return products.where((product) => product.category == category).toList();
  }

  int getAvailableProductsCount() {
    return products.where((product) => product.isAvailable).length;
  }
}
