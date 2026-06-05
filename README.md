# Smart Market App

A Flutter final project for a simple shop application.

## Project Idea

Smart Market App shows product categories, products, product details, search/filter, and profile/about information.

## Features

- Minimum 4 screens:
  - Home
  - Products
  - Product Details
  - Profile/About
- Bottom Navigation Bar with 3 items.
- Drawer navigation.
- `ListView.builder` from a list of model objects.
- Two model classes:
  - `ProductModel`
  - `CategoryModel`
- Controller/helper class:
  - `ProductController`
- Search/filter feature.
- Data passed from products screen to details screen.
- Uses `google_fonts` package.
- Uses asset images.

## Folder Structure

```text
lib/
 ├─ main.dart
 ├─ models/
 │   ├─ product_model.dart
 │   └─ category_model.dart
 ├─ controllers/
 │   └─ product_controller.dart
 ├─ screens/
 │   ├─ main_screen.dart
 │   ├─ home_screen.dart
 │   ├─ products_screen.dart
 │   ├─ product_details_screen.dart
 │   ├─ categories_screen.dart
 │   └─ profile_screen.dart
 └─ widgets/
     ├─ app_drawer.dart
     ├─ category_card.dart
     └─ product_card.dart
```

## Packages Used

```yaml
google_fonts: ^6.2.1
url_launcher: ^6.3.1
```

## How to Run

```bash
flutter pub get
flutter run
```

## Suggested Git Commits

```bash
git add .
git commit -m "Create Flutter project structure"

git add .
git commit -m "Add models and controller"

git add .
git commit -m "Add screens and navigation"

git add .
git commit -m "Add search filter and product details"
```

## Discussion Notes

### What is ProductModel?

`ProductModel` is a class used to represent one product. It contains product data such as title, category, price, description, rating, and image path.

### What is CategoryModel?

`CategoryModel` is a class used to represent one product category.

### Why use ListView.builder?

`ListView.builder` is used because the product list comes from a list of objects. It creates widgets dynamically instead of writing each product manually.

### How is data passed to details screen?

When the user taps a product, the selected `ProductModel` object is passed to `ProductDetailsScreen` using the constructor.

### OOP Concepts Used

- Classes: `ProductModel`, `CategoryModel`, `ProductController`
- Objects: product and category objects inside lists
- Constructor: used to create model objects
- Encapsulation: data and helper logic are organized inside model/controller classes