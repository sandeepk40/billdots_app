import 'package:billdot/app/modules/orderconfirmation/views/orderconfirmation_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/order_review_controller.dart';
import '../model.dart';

class BagScreen extends StatelessWidget {
  BagScreen({super.key});

  final CartController controller = Get.put(CartController());
  final Color accentRed = const Color(0xFFE85A5A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4F6B82),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 8.0,right: 8,bottom: 15),
        child: _bottomBar(),
      ),
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            Expanded(
              child: Obx(
                    () => ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: controller.cartItems.length,
                  itemBuilder: (context, index) {
                    final item = controller.cartItems[index];
                    return _cartItem(item, index);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children:  [
          InkWell(
              onTap: (){
                Get.back();
              },
              child: Icon(Icons.arrow_back, color: Colors.white)),
          Spacer(),
          Text(
            'BAG',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          Icon(Icons.shopping_cart_outlined, color: Colors.white),
        ],
      ),
    );
  }

  Widget _cartItem(CartItem item, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 100,
            width: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(color: Colors.white),
                          ), Text(
                            item.description,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.white),
                      onPressed: () => controller.removeItem(index),
                    )
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _qtyButton(item, index),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '₹${item.originalPrice}',
                      style: const TextStyle(
                        color: Colors.white70,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Obx(
                          () => Text(
                        '₹${item.price * item.quantity.value}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _qtyButton(CartItem item, int index) {
    return Obx(
          () => Container(
        height: 28,
        width: 70,
        decoration: BoxDecoration(
          color: accentRed,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GestureDetector(
              onTap: () => controller.decrementQty(index),
              child: const Text('-', style: TextStyle(color: Colors.white)),
            ),
            Text(
              item.quantity.value.toString(),
              style: const TextStyle(color: Colors.white),
            ),
            GestureDetector(
              onTap: () => controller.incrementQty(index),
              child: const Text('+', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bottomBar() {
    return Container(
      height: 70,
      padding: EdgeInsets.only(bottom: 20),
      color: Colors.grey.shade700,
      child: Row(
        children: [
          Expanded(
            child: Center(
              child: Obx(
                    () => Text(
                  '₹${controller.totalAmount}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: (){
                Get.to(OrderconfirmationView());
              },
              child: Container(
                color: accentRed,
                child: const Center(
                  child: Text(
                    'CHECK OUT ➜',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
