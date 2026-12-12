import 'dart:ui';

import 'package:grocery_app/data/cart_item.dart';
import 'package:grocery_app/data/grocery.dart';
import 'package:grocery_app/data/product_category.dart';

const primaryColor = Color(0xFF53B175);

//? mock data
// groceries
final groceries = [
  Grocery(
    title: "Organic Bananas",
    subtitle: "7pcs",
    price: 4.99,
    pictureURI: "assets/groceries/banana.png",
    category: ProductCategory.fruitsVeggies,
  ),
  Grocery(
    title: "Red Apple",
    subtitle: "1kg",
    price: 4.99,
    pictureURI: "assets/groceries/apple.png",
    category: ProductCategory.fruitsVeggies,
  ),
  Grocery(
    title: "Bell Pepper Red",
    subtitle: "1kg",
    price: 4.99,
    pictureURI: "assets/groceries/bell_pepper.png",
    category: ProductCategory.fruitsVeggies,
  ),
  Grocery(
    title: "Ginger",
    subtitle: "250gm",
    price: 3.99,
    pictureURI: "assets/groceries/ginger.png",
    category: ProductCategory.fruitsVeggies,
  ),
  Grocery(
    title: "Beef Bone",
    subtitle: "1kg",
    price: 14.99,
    pictureURI: "assets/groceries/beef.png",
    category: ProductCategory.meatFish,
  ),
  Grocery(
    title: "Broiler Chicken",
    subtitle: "1kg",
    price: 9.99,
    pictureURI: "assets/groceries/chicken.png",
    category: ProductCategory.meatFish,
  ),
  Grocery(
    title: "Diet Coke",
    subtitle: "355ml",
    price: 1.99,
    pictureURI: "assets/groceries/diet_coke.png",
    category: ProductCategory.beverages,
  ),
  Grocery(
    title: "Sprite Can",
    subtitle: "325ml",
    price: 1.50,
    pictureURI: "assets/groceries/sprite.png",
    category: ProductCategory.beverages,
  ),
  Grocery(
    title: "Apple Juice",
    subtitle: "2L",
    price: 15.99,
    pictureURI: "assets/groceries/apple_juice.png",
    category: ProductCategory.beverages,
  ),
  Grocery(
    title: "Orange Juice",
    subtitle: "2L",
    price: 15.99,
    pictureURI: "assets/groceries/orange_juice.png",
    category: ProductCategory.beverages,
  ),
  Grocery(
    title: "Coca Cola Can",
    subtitle: "325ml",
    price: 4.99,
    pictureURI: "assets/groceries/cola.png",
    category: ProductCategory.beverages,
  ),

  Grocery(
    title: "Pepsi Can",
    subtitle: "330ml",
    price: 4.99,
    pictureURI: "assets/groceries/pepsi.png",
    category: ProductCategory.beverages,
  ),
];

// cart items
final cartItems = [
  CartItem(
    title: "Organic Bananas",
    subtitle: "7pcs",
    price: 4.99,
    pictureURI: "assets/groceries/banana.png",
    category: ProductCategory.fruitsVeggies,
  ),

  CartItem(
    title: "Bell Pepper Red",
    subtitle: "1kg",
    price: 4.99,
    pictureURI: "assets/groceries/bell_pepper.png",
    category: ProductCategory.fruitsVeggies,
  ),
  CartItem(
    title: "Ginger",
    subtitle: "250gm",
    price: 3.99,
    pictureURI: "assets/groceries/ginger.png",
    category: ProductCategory.fruitsVeggies,
  ),
  CartItem(
    title: "Beef Bone",
    subtitle: "1kg",
    price: 14.99,
    pictureURI: "assets/groceries/beef.png",
    category: ProductCategory.meatFish,
  ),
];

final exclusiveOffers = [groceries[0], groceries[1], groceries[4]];
final bestSelling = [groceries[2], groceries[3]];
