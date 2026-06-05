class ProductModel {
  final int id;
  final String title;
  final String category;
  final double price;
  final String imagePath;
  final String description;
  final double rating;
  final bool isAvailable;

  const ProductModel({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.imagePath,
    required this.description,
    required this.rating,
    required this.isAvailable,
  });
}