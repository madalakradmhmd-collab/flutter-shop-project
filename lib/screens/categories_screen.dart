import 'package:flutter/material.dart';

import '../controllers/product_controller.dart';
import '../widgets/category_card.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProductController();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        itemCount: controller.categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 1.25,
        ),
        itemBuilder: (context, index) {
          return CategoryCard(category: controller.categories[index]);
        },
      ),
    );
  }
}