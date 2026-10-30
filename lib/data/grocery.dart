import 'package:grocery_app/data/product_category.dart';

class Grocery {
  final String title;
  final String subtitle;
  final double price;
  final String pictureURI;
  final ProductCategory category;

  Grocery({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.pictureURI,
    required this.category,
  });
}
