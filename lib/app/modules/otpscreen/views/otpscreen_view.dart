import 'package:billdot/app/modules/cashscreen/views/cashscreen_view.dart';
import 'package:billdot/common_widgets/common_text.dart';
import 'package:billdot/common_widgets/custom_button.dart';
import 'package:billdot/core/them/const_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../controllers/otpscreen_controller.dart';

class OtpscreenView extends GetView<OtpscreenController> {
  const OtpscreenView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(OtpscreenController());
    return GetBuilder<OtpscreenController>(builder: (contoller) {
      return Scaffold(
        body: Container(
          height: Get.height,
          decoration: BoxDecoration(color: Colors.white
              // gradient: LinearGradient(
              //   begin: Alignment.topRight,
              //   end: Alignment.bottomLeft,
              //   // stops: [1, 0.3, 0.5, 0.5, 0.8, 0, 1, 1],
              //   colors: [
              //     Color(0xFF2D6461),
              //     Color(0xFF44756F),
              //     Color(0xFF477871),
              //     Color(0xFF174946),
              //     Color(0xFF144644),
              //     Color(0xFF124441),
              //     Color(0xFF022E2D),
              //     Color(0xFF083936),
              //     Color(0xFF053331),
              //     Color(0xFF043331),
              //   ],
              // ),
              ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 60.h,
                ),
                Expanded(
                  child: Container(
                    width: Get.width,
                    decoration: BoxDecoration(
                        color: ConstColor.whiteColor,
                        borderRadius: BorderRadius.circular(0.r)),
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 15.h,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Get.back();
                                  },
                                  child: Icon(
                                    Icons.arrow_back_ios,
                                    size: 30,
                                  ),
                                ),
                                SizedBox(
                                  width: 15.w,
                                ),
                                Image.asset(
                                  'assets/logo2.png',
                                  height: 50.w,
                                  width: 50.w,
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            Row(
                              children: [
                                CommonText(
                                  text: "UPI",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(
                                  width: 3.w,
                                ),
                                CommonText(
                                  text: ".",
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(
                                  width: 3.w,
                                ),
                                CommonText(
                                  text: "Investments",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(
                                  width: 3.w,
                                ),
                                CommonText(
                                  text: ".",
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(
                                  width: 3.w,
                                ),
                                CommonText(
                                  text: "Loans",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(
                                  width: 3.w,
                                ),
                                CommonText(
                                  text: ".",
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(
                                  width: 3.w,
                                ),
                                CommonText(
                                  text: "Insurance",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 30.h,
                            ),
                            CommonText(
                              text: "Enter OTP",
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w800,
                            ),
                            SizedBox(
                              height: 5.h,
                            ),
                            Row(
                              children: [
                                CommonText(
                                  text: "Sent to ",
                                  fontSize: 12.sp,
                                ),
                                CommonText(
                                  text: "+91 8200000000",
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(
                                  width: 5.w,
                                ),
                                CommonText(
                                  text: "Edit",
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                  textDecoration: TextDecoration.underline,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                            PinCodeTextField(
                              appContext: Get.context!,
                              textStyle: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                              ),
                              length: 6,
                              keyboardType: TextInputType.number,

                              // textInputAction: TextInputAction.none,
                              // controller: controller.otpController,

                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter
                                    .digitsOnly, // Allow only digits
                              ],
                              onChanged: (val) {
                                // controller.otpResError = null;
                                // WidgetsBinding.instance.addPostFrameCallback((_) {
                                //   controller.update();
                                // });
                              },
                              validator: (value) {
                                return null;
                              },
                              pinTheme: PinTheme(
                                  shape: PinCodeFieldShape.box,
                                  activeColor: Colors.grey.shade300,
                                  inactiveColor: Colors.grey.shade300,
                                  activeFillColor: ConstColor.whiteColor,
                                  inactiveFillColor: ConstColor.whiteColor,
                                  selectedColor: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(5.r),
                                  fieldWidth: 40.w),
                            ),
                            Obx(
                              () => Row(
                                children: [
                                  controller.enableResendOtp.value
                                      ? SizedBox()
                                      : CommonText(
                                          text: 'Request new OTP in',
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  const SizedBox(
                                    width: 6,
                                  ),
                                  controller.enableResendOtp.value
                                      ? GestureDetector(
                                          onTap: () async {
                                            controller.otpController.clear();
                                            controller.update();
                                            // controller.otpResError = null;
                                            WidgetsBinding.instance
                                                .addPostFrameCallback(
                                                    (_) async {
                                              controller.timer?.cancel();
                                              controller.secondsRemaining =
                                                  150.obs;
                                              controller.enableResendOtp.value =
                                                  false;
                                              await controller.timerRemain();
                                              // contoller.timerRemain();
                                              // controller.resendApiCall(context);
                                              controller.update();
                                            });
                                            // controller.loginFormKey.currentState!.reset();
                                            // controller.loginFormKey.currentState!.reset();
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.only(
                                              bottom:
                                                  1, // Space between underline and text
                                            ),
                                            decoration: const BoxDecoration(
                                              border: Border(
                                                bottom: BorderSide(
                                                  color:
                                                      ConstColor.boldBlackColor,
                                                  width:
                                                      1.0, // Underline thickness
                                                ),
                                              ),
                                            ),
                                            child: CommonText(
                                              text: 'Resend',
                                              fontColor:
                                                  ConstColor.boldBlackColor,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        )
                                      : CommonText(
                                          text:
                                              "0${(controller.secondsRemaining.value / 60).floor().toStringAsFixed(0)} : ${(controller.secondsRemaining.value % 60).toString().length == 1 ? '0' : ''}${controller.secondsRemaining.value % 60}",
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w700,
                                          fontColor: ConstColor.boldBlackColor,
                                        ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 30.h,
                            ),
                            Row(
                              children: [
                                Expanded(
                                    child: CustomButton(
                                  onBtnPress: () {
                                    Get.to(CashscreenView());
                                  },
                                  borderRadius: 5,
                                  buttonText: 'Verify',
                                  textColor: Colors.white,
                                  backgroundColor: Color(0XFF827088),
                                ))
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 30.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
