import 'package:billdot/app/modules/login/controllers/login_controller.dart';
import 'package:get/get.dart';
import '../controllers/forgot_controller.dart';

class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPasswordController>(
      () => ForgotPasswordController(),
    );
    Get.lazyPut<LoginController>(() => LoginController());
  }
}
