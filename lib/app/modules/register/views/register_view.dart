import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../../../common_widgets/common_text.dart';
import '../../../../common_widgets/common_textform_field.dart';
import '../../../../common_widgets/custom_button.dart';
import '../../../../core/them/const_color.dart';
import '../controllers/register_controller.dart';
import 'package:flutter/services.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        decoration: BoxDecoration(
          color: ConstColor.appBackgroundColor,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Form(
              key: controller.registerFormKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 40.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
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
                  SizedBox(
                    height: 10.h,
                  ),
                  CommonTextFormField(
                    hintText: 'Full Name',
                    fontColor: Colors.white,
                    controller: controller.fullNameTextEditingController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Full name is required";
                      }
                      return null;
                    },
                  ),
                  SizedBox(
                    height: 8.h,
                  ),
                  CommonTextFormField(
                    fontColor: Colors.white,
                    hintText: 'Email Address',
                    keyboardType: TextInputType.emailAddress,
                    controller: controller.emailTextEditingController,
                    onChanged: (value) {
                      controller.onChangeMethod(value);
                    },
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

                  Obx(()=>
                     Visibility(
                       visible: controller.isOtpSent.value,
                       child: Column(
                         children: [
                           SizedBox(
                             height: 8.h,
                           ),
                           CommonTextFormField(
                             fontColor: Colors.white,
                             hintText: 'Enter otp',
                             keyboardType: TextInputType.number,
                             controller: controller.otpTextEditingController,
                             validator: (value) {
                               if (value == null || value.isEmpty) {
                                 return "OTP is required";
                               }
                               return null;
                             },
                           ),
                         ],
                       ),
                     ),
                  ),

                  Obx(()=>
                    Visibility(
                        visible: controller.isShowValidateBtn.value,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            TextButton(onPressed: (){
                              controller.sendOtp();
                            }, child: controller.isLoading.value ? Center(child: CircularProgressIndicator(color: Colors.white,),): Text("Send OTP",style: TextStyle(color: Colors.white, decoration: TextDecoration.underline,  decorationColor: Colors.white,
                              decorationThickness: 2
                            ),)),
                          ],
                        )),
                  ),
                  Obx(()=>
                    Visibility(
                        visible: controller.isOtpSent.value,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            TextButton(onPressed: (){
                              controller.verifyOtp();
                            }, child: controller.isLoading.value ? Center(child: CircularProgressIndicator(color: Colors.white,),): Text("Verify OTP",style: TextStyle(color: Colors.white,decoration: TextDecoration.underline,    decorationColor: Colors.white,
                              decorationThickness: 2
                            ),)),
                            TextButton(onPressed: (){
                              if(controller.showResend.value) {
                                controller.sendOtp();
                              }
                            }, child: Text(controller.showResend.value ? "Resend OTP" : controller.timerText,style: TextStyle(color: Colors.white,decoration: controller.showResend.value ? TextDecoration.underline : TextDecoration.none,  decorationColor: Colors.white,
                              decorationThickness: 2
                            ),)),
                          ],
                        )),
                  ), Obx(()=>
                    Visibility(
                        visible: controller.isOtpVerified.value,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text("OTP Verified",style: TextStyle(color: Colors.green,
                                decorationThickness: 2,
                                fontWeight: FontWeight.bold
                              ),),
                            ],
                          ),
                        )),
                  ),
                  CommonTextFormField(
                    fontColor: Colors.white,
                    textInputFormatter: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    keyboardType: TextInputType.number,
                    hintText: 'Phone Number',
                    controller: controller.phoneNumberTextEditingController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Phone number is required";
                      }else if(value.length < 10){
                        return "Invalid Phone number";
                      }
                      return null;
                    },
                  ),
                  SizedBox(
                    height: 8.h,
                  ),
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
                        if (value.length < 6) {
                          return "Password must be at least 6 characters";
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
                  SizedBox(
                    height: 8.h,
                  ),
                  Obx(
                        () => CommonTextFormField(
                      hintText: 'Confirm Password',
                      controller: controller.confirmPasswordTextEditingController,
                      obscureText: controller.isPasswordHidden.value,
                      fontColor: Colors.white,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Confirm password is required";
                        }
                        if (value != controller.passwordTextEditingController.text) {
                          return "Passwords do not match";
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
                  SizedBox(height: 60.h),
                  Obx(()=> Center(
                      child: SizedBox(
                        width: 200.w,
                        child: controller.isProceedLoading.value ? Center(child: CircularProgressIndicator(color: Colors.white)) : CustomButton(
                          onBtnPress: () {
                            if (controller.registerFormKey.currentState!.validate()) {
                              if(controller.isOtpVerified.value) {
                                controller.registerProceedBtn();
                              }else{
                                Fluttertoast.showToast(
                                    msg: "Please Verify OTP first",
                                    toastLength: Toast.LENGTH_SHORT,
                                    gravity: ToastGravity.BOTTOM,
                                    timeInSecForIosWeb: 1,
                                    fontSize: 16.0
                                );
                              }
                            }
                          },
                          buttonText: "SIGNUP",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          borderRadius: 50,
                          textColor: ConstColor.boldBlackColor,
                          backgroundColor: ConstColor.yellowColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CommonText(
                        text: "I have an account? ",
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        fontColor: ConstColor.whiteColor,
                      ),
                      InkWell(
                        onTap: (){
                          Get.offNamed('/login');
                          },
                        child: CommonText(
                          text: "Login",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          fontColor: ConstColor.yellowColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 50.h,)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
