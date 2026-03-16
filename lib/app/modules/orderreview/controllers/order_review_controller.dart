import 'package:get/get.dart';

import '../model.dart';

class CartController extends GetxController {
  var cartItems = <CartItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    cartItems.addAll([
      CartItem(title: 'Black Oversized',description: "Unisex T-shirt", price: 499, originalPrice: 799),
      CartItem(title: 'Men 100% Premium',description: "Cotton Boxer", price: 299, originalPrice: 499),
      CartItem(title: 'Grey Oversized',description: "Unisex T-shirt", price: 499, originalPrice: 799),
      CartItem(title: 'Men Slim Fit Jeans',description: "", price: 1299, originalPrice: 2499),
    ]);
  }

  void incrementQty(int index) {
    cartItems[index].quantity++;
  }

  void decrementQty(int index) {
    if (cartItems[index].quantity > 1) {
      cartItems[index].quantity--;
    }
  }

  void removeItem(int index) {
    cartItems.removeAt(index);
  }

  int get totalAmount {
    return cartItems.fold(
      0,
          (sum, item) => sum + (item.price * item.quantity.value),
    );
  }
}
