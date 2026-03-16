import 'dart:convert';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../../../../core/utils.dart';
import '../../../../helper/shared_preferences_service.dart';
import '../../bottombar/views/bottombar_view.dart';


class LoginController extends GetxController with StateMixin{
  final loginFormKey = GlobalKey<FormState>();

  final emailTextEditingController = TextEditingController();
  final passwordTextEditingController = TextEditingController();

  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$');

  RxBool isPasswordHidden = true.obs;
  RxBool rememberMe = false.obs;
  RxBool isLoading = false.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void toggleRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  Future<void> loginProceedBtn()async{
    isLoading.value = true;
    try{
      var request = http.Request('POST', Uri.parse(Utils.baseUrl+Utils.loginEndUrl));
      request.body = json.encode({
        "email": emailTextEditingController.text.trim().toString(),
        "password": passwordTextEditingController.text.trim().toString()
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
        isLoading.value = false;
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
        isLoading.value = false;
        change("error",status: RxStatus.success());
      }
    }catch(e, stack){
      isLoading.value = false;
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

}
