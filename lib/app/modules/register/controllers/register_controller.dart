import 'dart:async';
import 'dart:convert';

import 'package:billdot/core/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../helper/shared_preferences_service.dart';
import '../../bottombar/views/bottombar_view.dart';

class RegisterController extends GetxController with StateMixin {
  //TODO: Implement RegisterController
  final registerFormKey = GlobalKey<FormState>();

  TextEditingController fullNameTextEditingController = TextEditingController();
  TextEditingController emailTextEditingController = TextEditingController();
  TextEditingController phoneNumberTextEditingController = TextEditingController();
  TextEditingController passwordTextEditingController = TextEditingController();
  TextEditingController confirmPasswordTextEditingController = TextEditingController();
  TextEditingController otpTextEditingController = TextEditingController();

  final count = 0.obs;
  final RxString emailError = "".obs;
  final RxBool isShowValidateBtn = false.obs;
  final RxBool isOtpSent = false.obs;
  final RxBool isLoading = false.obs;
  final RxBool isProceedLoading = false.obs;
  final RxBool isOtpVerified = false.obs;
  RxBool isPasswordHidden = true.obs;


  RxInt _secondsRemaining = 120.obs;
  Timer? _timer;
  RxBool showResend = false.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;

  bool validationAllField(){
    if(fullNameTextEditingController.text.isEmpty){
      return false;
    }else if(emailTextEditingController.text.isEmpty){
      return false;
    }else if(phoneNumberTextEditingController.text.isEmpty){
      return false;
    }else if(passwordTextEditingController.text.isEmpty){
      return false;
    }else if(confirmPasswordTextEditingController.text.isEmpty){
      return false;
    }else{
      return true;
    }
  }

  final RegExp emailRegex =
  RegExp(r'^[\w.-]+@[\w-]+\.com$');

  bool isValidEmail(String email) {
    return emailRegex.hasMatch(email.trim());
  }

 void onChangeMethod(String value) {
   if (!showResend.value &&  value.isNotEmpty && emailRegex.hasMatch(value)) {
     isShowValidateBtn.value = true;
     isOtpVerified.value = false;

   } else {
     isShowValidateBtn.value = false;
   }
   change("success",status: RxStatus.success());
 }

 Future<void> sendOtp()async{
   isLoading.value = true;
   try{
   var request = http.Request('POST', Uri.parse(Utils.baseUrl+Utils.otpEndUrl));
   request.body = json.encode({
     "email": emailTextEditingController.text.trim().toString()
   });
   request.headers.addAll(Utils.header);
   http.StreamedResponse response = await request.send();
   print("awat ${response.statusCode} ${request.body}");
   if (response.statusCode == 200) {
    final responseData = await response.stream.bytesToString();
    final Map<String, dynamic> jsonData = jsonDecode(responseData);

    isOtpSent.value = true;
    isShowValidateBtn.value = false;
    isLoading.value = false;
    startTimer();
    Fluttertoast.showToast(
        msg: jsonData["message"],
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        fontSize: 16.0
    );
    change("newState",status: RxStatus.success());
   }
   else {
     isLoading.value = false;
     isOtpSent.value = false;
     Fluttertoast.showToast(
         msg: "Something Went Wrong please try again",
         toastLength: Toast.LENGTH_SHORT,
         gravity: ToastGravity.BOTTOM,
         timeInSecForIosWeb: 1,
         fontSize: 16.0
     );
     change("error",status: RxStatus.success());
   }
 }catch(e, stack){
  print("inside catch $e $stack");
  isLoading.value = false;
  isOtpSent.value = false;
  Fluttertoast.showToast(
      msg: "Something Went Wrong please try again",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      fontSize: 16.0
  );
  change("error",status: RxStatus.success());
   }
  }

  void startTimer() {
    showResend.value = false;
    _secondsRemaining.value = 120;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining.value > 0) {
          _secondsRemaining--;
          change("newState",status: RxStatus.success());
      } else {
        showResend.value = true;
        timer.cancel();
        change("newState",status: RxStatus.success());
      }
    });
  }

  String get timerText {
    int minutes = _secondsRemaining.value ~/ 60;
    int seconds = _secondsRemaining.value % 60;
    return "$minutes:${seconds.toString().padLeft(2, '0')}";
  }

 Future<void> verifyOtp()async{
   isLoading.value = true;
   try{
   var request = http.Request('POST', Uri.parse(Utils.baseUrl+Utils.verifyOtpEndUrl));
   request.body = json.encode({
     "email": emailTextEditingController.text.trim().toString(),
     "otp": otpTextEditingController.text.trim().toString()
   });
   request.headers.addAll(Utils.header);
   http.StreamedResponse response = await request.send();
   if (response.statusCode == 200) {
    isOtpVerified.value = true;
    isLoading.value = false;
    showResend.value = false;
    isShowValidateBtn.value = false;
    isOtpSent.value = false;
    Fluttertoast.showToast(
        msg: "OTP Verified successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        fontSize: 16.0
    );
    change("newState",status: RxStatus.success());
   }
   else {
     isLoading.value = false;
     isShowValidateBtn.value = true;
     isOtpVerified.value = false;
     Fluttertoast.showToast(
         msg: "OTP has expired",
         toastLength: Toast.LENGTH_SHORT,
         gravity: ToastGravity.BOTTOM,
         timeInSecForIosWeb: 1,
         fontSize: 16.0
     );
     change("error",status: RxStatus.success());
   }
 }catch(e, stack){
  isLoading.value = false;
  isOtpVerified.value = false;
  Fluttertoast.showToast(
      msg: "Something Went Wrong please try again",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      fontSize: 16.0
  );
  change("error",status: RxStatus.success());
   }
  }

  Future<void> registerProceedBtn()async{
    isProceedLoading.value = true;
    try{
      var request = http.Request('POST', Uri.parse(Utils.baseUrl+Utils.registerEndUrl));
      request.body = json.encode({
        "name": fullNameTextEditingController.text.trim().toString(),
        "email": emailTextEditingController.text.trim().toString(),
        "password": passwordTextEditingController.text.trim().toString(),
        "phoneNumber": phoneNumberTextEditingController.text.trim().toString(),
        "deviceInfo": "Android 14, Samsung S23",
        "fcmToken": "fcm_dummy_token_987654",
        "userType": "customer",
        "privacyPolicyAccepted": true
      });
      request.headers.addAll(Utils.header);
      http.StreamedResponse response = await request.send();
      final responseData = await response.stream.bytesToString();
      final Map<String, dynamic> jsonData = jsonDecode(responseData);
      if (response.statusCode == 200) {
        Fluttertoast.showToast(
            msg: jsonData["message"],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            fontSize: 16.0
        );
        isProceedLoading.value = false;
        SharedPrefs.setString("DisplayName", jsonData["user"]["name"]);
        SharedPrefs.setBool("isBioMetricEnable",false);
        Get.off(() => const BottombarView());
        change("newState",status: RxStatus.success());
      }
      else {
        Fluttertoast.showToast(
            msg: jsonData["message"],
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            timeInSecForIosWeb: 1,
            fontSize: 16.0
        );
        isProceedLoading.value = false;
        change("error",status: RxStatus.success());
      }
    }catch(e, stack){
      print("datat ${stack}");
      isProceedLoading.value = false;
      Fluttertoast.showToast(
          msg: "Something Went Wrong please try again",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          fontSize: 16.0
      );
      change("error",status: RxStatus.success());
    }
  }
  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }
}
