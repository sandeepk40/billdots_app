import 'package:get/get.dart';

import '../controllers/cartlist_controller.dart';

class CartlistBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CartlistController>(
      () => CartlistController(),
    );
  }
}
