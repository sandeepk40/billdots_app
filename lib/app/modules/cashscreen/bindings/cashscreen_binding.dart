import 'package:get/get.dart';

import '../controllers/cashscreen_controller.dart';

class CashscreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CashscreenController>(
      () => CashscreenController(),
    );
  }
}
