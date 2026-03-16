import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OtpscreenController extends GetxController {
  //TODO: Implement OtpscreenController

  final count = 0.obs;
  RxInt secondsRemaining = 150.obs;
  Timer? timer;
  RxBool enableResendOtp = false.obs;
  final otpController = TextEditingController();
  @override
  void onInit() {
    super.onInit();
    timerRemain();
  }

  timerRemain() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (secondsRemaining != 0.obs) {
        secondsRemaining.value--;
      } else {
        enableResendOtp.value = true;
        timer?.cancel();
      }
    });
  }

  void increment() => count.value++;
}
