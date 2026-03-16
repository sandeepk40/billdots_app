import 'package:get/get.dart';

import '../controllers/loanscreen_controller.dart';

class LoanscreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoanscreenController>(
      () => LoanscreenController(),
    );
  }
}
