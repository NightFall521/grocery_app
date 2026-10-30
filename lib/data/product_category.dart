import 'package:flutter/material.dart';

enum ProductCategory {
  fruitsVeggies(
    "Fresh Fruits & Vegetables",
    Color(0xFF53B175),
    0.7,
    0.1,
    "fruits",
  ),
  cookingOil("Cooking Oil & Ghee", Color(0xFFF8A44C), 0.7, 0.1, "oil"),
  meatFish("Meat & Fish", Color(0xFFF7A593), 1, 0.25, "meat"),
  bakerySnacks("Bakery & Snacks", Color(0xFFD3B0E0), 1, 0.25, "bakery"),
  dairyEggs("Dairy & Eggs", Color(0xFFFDE598), 1, 0.25, "eggs"),
  beverages("Beverages", Color(0xFFB7DFF5), 1, 0.25, "cola");

  final String label;
  final Color color;
  final double strokeOpacity;
  final double containerOpacity;
  final String photoName;

  const ProductCategory(
    this.label,
    this.color,
    this.strokeOpacity,
    this.containerOpacity,
    this.photoName,
  );
}
