import 'package:get/get.dart';

import '../controllers/scanpage_controller.dart';

class ScanpageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScanpageController>(
      () => ScanpageController(),
    );
  }
}
