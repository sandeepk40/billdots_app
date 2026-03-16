import 'package:get/get.dart';

class CartItem {
  String title;
  String description;
  int price;
  int originalPrice;
  RxInt quantity;

  CartItem({
    required this.title,
    required this.description,
    required this.price,
    required this.originalPrice,
    int qty = 1,
  }) : quantity = qty.obs;
}
