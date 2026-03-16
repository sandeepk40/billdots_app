import 'package:billdot/app/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../helper/shared_preferences_service.dart';

class ProfileController extends GetxController with StateMixin{
  RxString userName = "sandeep".obs;
  RxString savedAmount = "₹93".obs;
  RxString membership = "Gold member".obs;
  RxBool isBioEnable = false.obs;

@override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    checkBioMetricEnable();
  }
  void checkBioMetricEnable(){
    final bool bioMetricEnable =  SharedPrefs.getBool("isBioMetricEnable");
    isBioEnable.value = bioMetricEnable;
    change("success",status: RxStatus.success());

  }

  void onChangeBioMetric(bool value){
      SharedPrefs.setBool("isBioMetricEnable",value);
      isBioEnable.value =value;
      if(isBioEnable.value){
        Future.delayed(Duration(milliseconds: 10),(){
          Get.offNamed(AppPages.INITIAL);
        });
      }
      change("change",status: RxStatus.success());

  }
  void logout() {
    // clear storage / token
    Get.offAllNamed('/authentication');
  }

  String getInitials(String name) {
    return name
        .split(' ')
        .map((e) => e[0])
        .take(2)
        .join()
        .toUpperCase();
  }
}