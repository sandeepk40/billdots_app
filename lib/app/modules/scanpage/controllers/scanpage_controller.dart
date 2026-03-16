import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScanpageController extends GetxController with StateMixin{
  //TODO: Implement ScanpageController

  List<Map<String,String>> cartList = [];
  final count = 0.obs;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  bool qrEnable = false;
  // @override
  // void onInit() {
  //   super.onInit();
  //   if (Platform.isAndroid) {
  //     controller!.pauseCamera();
  //   } else if (Platform.isIOS) {
  //     controller!.resumeCamera();
  //   }
  // }

  chnageMethod() {
    qrEnable = !qrEnable;
    update();
  }

  void increment() => count.value++;
  
  void updateAddToCardList(){
    cartList.add({"id":"1","title":"Black,"});
    change("cartUpdate",status: RxStatus.success());
  }
}
