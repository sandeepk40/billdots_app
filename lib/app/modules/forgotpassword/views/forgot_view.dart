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
import '../controllers/forgot_controller.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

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
              key: controller.forgotPasswordFormKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 40.h),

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

                  SizedBox(height: 10.h),
                  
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
                      hintText: 'New Password',
                      controller: controller.passwordTextEditingController,
                      obscureText: controller.isPasswordHidden.value,
                      fontColor: Colors.white,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "New Password is required";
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
                  SizedBox(height: 60,),
                  /// Login Button
                  Obx(() =>
                     Center(
                      child: SizedBox(
                        width: 200.w,
                        child: controller.isLoading.value ? Center(child: CircularProgressIndicator(color: Colors.white)) : CustomButton(
                          buttonText: "SUBMIT",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          borderRadius: 50,
                          textColor: ConstColor.boldBlackColor,
                          backgroundColor: ConstColor.yellowColor,
                          onBtnPress: () {
                            if (controller.forgotPasswordFormKey.currentState!.validate()) {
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
                        text: "Don't need to change password? ",
                        fontSize: 16.sp,
                        fontColor: Colors.white,
                      ),
                      GestureDetector(
                        onTap: () =>  Get.back(),
                        child: CommonText(
                          text: "Login",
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
