import 'package:billdot/app/modules/bottombar/views/bottombar_view.dart';
import 'package:billdot/common_widgets/common_text.dart';
import 'package:billdot/common_widgets/common_textform_field.dart';
import 'package:billdot/core/constant/sizedbox_const.dart';
import 'package:billdot/core/them/const_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../common_widgets/custom_button.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        decoration: const BoxDecoration(
          color: ConstColor.appBackgroundColor,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Form(
              key: controller.loginFormKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 50.h),

                  /// Logo
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/applogo.png',
                        height: 250.w,
                        width: 250.w,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                  CommonText(
                    text: "Hi !\nWelcome,",
                    fontSize: 22.sp,
                    fontColor: ConstColor.yellowColor,
                    fontWeight: FontWeight.w800,
                  ),

                  SizedBox(height: 20.h),

                  /// Email
                  CommonTextFormField(
                    hintText: 'Email Address',
                    keyboardType: TextInputType.emailAddress,
                    controller: controller.emailTextEditingController,
                    fontColor: Colors.white,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Email is required";
                      }
                      if (!controller.emailRegex.hasMatch(value)) {
                        return "Invalid email address";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 20.h),

                  /// Password
                  Obx(
                        () => CommonTextFormField(
                      hintText: 'Password',
                      controller: controller.passwordTextEditingController,
                      obscureText: controller.isPasswordHidden.value,
                      fontColor: Colors.white,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password is required";
                        }
                        return null;
                      },
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isPasswordHidden.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.white,
                        ),
                        onPressed: controller.togglePasswordVisibility,
                      ),
                    ),
                  ),

                  sizedBox15,

                  /// Remember me & Forgot
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(
                            () => GestureDetector(
                          onTap: controller.toggleRememberMe,
                          child: Row(
                            children: [
                              Container(
                                height: 20.w,
                                width: 20.w,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white),
                                  color: controller.rememberMe.value
                                      ? ConstColor.yellowColor
                                      : Colors.transparent,
                                ),
                              ),
                              SizedBox(width: 10.w),
                              CommonText(
                                text: "Remember Me",
                                fontSize: 14.sp,
                                fontColor: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed("/forgotpassword");
                        },
                        child: CommonText(
                          text: "Forgot Password?",
                          fontSize: 14.sp,
                          fontColor: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 100.h),

                  /// Login Button
                  Obx(() =>
                     Center(
                      child: SizedBox(
                        width: 200.w,
                        child: controller.isLoading.value ? Center(child: CircularProgressIndicator(color: Colors.white)) : CustomButton(
                          buttonText: "LOGIN",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          borderRadius: 50,
                          textColor: ConstColor.boldBlackColor,
                          backgroundColor: ConstColor.yellowColor,
                          onBtnPress: () {
                            if (controller.loginFormKey.currentState!.validate()) {
                             controller.loginProceedBtn();
                            }
                          },
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 30.h),

                  /// Signup
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CommonText(
                        text: "Don't have an account? ",
                        fontSize: 16.sp,
                        fontColor: Colors.white,
                      ),
                      GestureDetector(
                        onTap: () => Get.offNamed("/register"),
                        child: CommonText(
                          text: "Sign up",
                          fontSize: 16.sp,
                          fontColor: ConstColor.yellowColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
