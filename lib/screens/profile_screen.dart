import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controllers/product_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> openFlutterWebsite() async {
    final Uri url = Uri.parse('https://flutter.dev');

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not open website');
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = ProductController();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 48,
            child: Icon(Icons.person, size: 52),
          ),
          const SizedBox(height: 14),
          const Text(
            'Mohammed Alakrad',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Text('Flutter Final Project'),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.inventory),
              title: const Text('Total Products'),
              trailing: Text('${controller.products.length}'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.check_circle),
              title: const Text('Available Products'),
              trailing: Text('${controller.getAvailableProductsCount()}'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.category),
              title: const Text('Categories'),
              trailing: Text('${controller.categories.length}'),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'About This App',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'This application was built using Flutter, Dart, model classes, controller class, navigation, ListView.builder, assets, packages, and simple MVC structure.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: openFlutterWebsite,
            icon: const Icon(Icons.open_in_browser),
            label: const Text('Open Flutter Website'),
          ),
        ],
      ),
    );
  }
}
