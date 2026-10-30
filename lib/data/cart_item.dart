import 'package:grocery_app/data/grocery.dart';

class CartItem extends Grocery {
  int quantity;

  CartItem({
    required super.title,
    required super.subtitle,
    this.quantity = 1,
    required super.price,
    required super.pictureURI,
    required super.category,
  });
}
