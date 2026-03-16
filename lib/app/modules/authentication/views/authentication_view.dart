import 'package:billdot/app/modules/login/views/login_view.dart';
import 'package:billdot/common_widgets/common_text.dart';
import 'package:billdot/common_widgets/custom_button.dart';
import 'package:billdot/core/them/const_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../register/views/register_view.dart';
import '../controllers/authentication_controller.dart';

class AuthenticationView extends GetView<AuthenticationController> {
  const AuthenticationView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: ConstColor.appBackgroundColor,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/applogo.png',
                height: 250.w,
                width: 250.w,
                fit: BoxFit.cover,
              ),
             SizedBox(height: 50.h),
              SizedBox(
                width: 200.w,
                child: CustomButton(
                  onBtnPress: () {
                    Get.offNamed("/login");
                  },
                  buttonText: "LOGIN",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  borderRadius: 50,
                  textColor: ConstColor.boldBlackColor,
                  backgroundColor: ConstColor.yellowColor,
                ),
              ),
              SizedBox(height: 20.h),
              SizedBox(
                width: 200.w,
                child: CustomButton(
                  onBtnPress: () {
                    Get.offNamed("/register");
                    },
                  buttonText: "SIGN UP",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  borderRadius: 50,
                  textColor: ConstColor.yellowColor,
                  backgroundColor: Colors.transparent,
                  borderColor: ConstColor.yellowColor,
                ),
              ),
              SizedBox(height: 70.h),
            ],
          ),
        ),
      ),
    );
  }
}
