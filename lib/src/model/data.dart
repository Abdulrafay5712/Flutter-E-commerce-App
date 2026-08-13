import 'package:flutter_ecommerce_app/src/model/category.dart';
import 'package:flutter_ecommerce_app/src/model/product.dart';

class AppData {
  static List<Product> productList = [
    Product(
        id: 1,
        name: 'Nike Air Max 200',
        price: 240.00,
        isSelected: true,
        isliked: true,
        image: 'assets/shooe_tilt_1.png',
        category: "Sneakers"),
    Product(
        id: 2,
        name: 'Nike Air Max 97',
        price: 220.00,
        isliked: false,
        image: 'assets/shoe_tilt_2.png',
        category: "Sneakers"),
    Product(
        id: 3,
        name: 'Leather Jacket',
        price: 300.00,
        isliked: false,
        image: 'assets/jacket.png',
        category: "Jacket"),
    Product(
        id: 4,
        name: 'Formal Jacket',
        price: 450.00,
        isliked: true,
        image: 'assets/jacket.png',
        category: "Jacket"),
    Product(
        id: 5,
        name: 'Rolex Watch',
        price: 1200.00,
        isliked: false,
        image: 'assets/watch.png',
        category: "Watch"),
    Product(
        id: 6,
        name: 'Smart Watch',
        price: 250.00,
        isliked: true,
        image: 'assets/watch.png',
        category: "Watch"),
    Product(
        id: 7,
        name: 'Running Shoes',
        price: 180.00,
        isliked: false,
        image: 'assets/shoe_tilt_2.png',
        category: "Sneakers"),
  ];
  static List<Product> cartList = [
    Product(
        id: 1,
        name: 'Nike Air Max 200',
        price: 240.00,
        isSelected: true,
        isliked: false,
        image: 'assets/small_tilt_shoe_1.png',
        category: "Sneakers"),
    Product(
        id: 2,
        name: 'Nike Air Max 97',
        price: 190.00,
        isliked: false,
        image: 'assets/small_tilt_shoe_2.png',
        category: "Sneakers"),
  ];
  static List<Category> categoryList = [
    Category(
        id: 1,
        name: "Sneakers",
        image: 'assets/shoe_thumb_2.png',
        isSelected: true),
    Category(id: 2, name: "Jacket", image: 'assets/jacket.png'),
    Category(id: 3, name: "Watch", image: 'assets/watch.png'),
  ];
  static List<String> showThumbnailList = [
    "assets/shoe_thumb_5.png",
    "assets/shoe_thumb_1.png",
    "assets/shoe_thumb_4.png",
    "assets/shoe_thumb_3.png",
  ];
  static String description =
      "Clean lines, versatile and timeless—the people shoe returns with the Nike Air Max 90. Featuring the same iconic Waffle sole, stitched overlays and classic TPU accents you come to love, it lets you walk among the pantheon of Air. Nothing as fly, nothing as comfortable, nothing as proven. The Nike Air Max 90 stays true to its OG running roots with the iconic Waffle sole, stitched overlays and classic TPU details. Classic colours celebrate your fresh look while Max Air cushioning adds comfort to the journey.";
}
