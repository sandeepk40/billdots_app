import 'package:get/get.dart';

import '../controllers/order_review_controller.dart';

class OrderconfirmationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CartController>(
      () => CartController(),
    );
  }
}
