import 'package:billdot/app/modules/otpscreen/views/otpscreen_view.dart';
import 'package:billdot/common_widgets/common_text.dart';
import 'package:billdot/common_widgets/custom_button.dart';
import 'package:billdot/core/them/const_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/loanscreen_controller.dart';

class LoanscreenView extends GetView<LoanscreenController> {
  const LoanscreenView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(LoanscreenController());
    return GetBuilder<LoanscreenController>(builder: (controller) {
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
                              text: "Enter mobile number",
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w800,
                            ),
                            SizedBox(
                              height: 15.h,
                            ),
                            TextFormField(
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                prefixIcon: SizedBox(
                                  width: 60.w,
                                  child: Center(
                                    child: CommonText(
                                      text: "+91",
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 1, color: Colors.grey)),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        width: 1, color: Colors.grey)),
                              ),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            CommonText(
                              text:
                                  "To use UPI, please enter the mobile number linked to your bank account",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                controller.termsAgree
                                    ? GestureDetector(
                                        onTap: () {
                                          controller.termsAgree = false;
                                          controller.update();
                                        },
                                        child: Container(
                                          height: 20.w,
                                          width: 20.w,
                                          decoration: BoxDecoration(
                                            color: Color(0xFF144644),
                                            border: Border.all(
                                                width: 1, color: Colors.black),
                                          ),
                                          child: Center(
                                            child: Icon(
                                              Icons.check,
                                              color: Colors.white,
                                              size: 15,
                                            ),
                                          ),
                                        ),
                                      )
                                    : GestureDetector(
                                        onTap: () {
                                          controller.termsAgree = true;
                                          controller.update();
                                        },
                                        child: Container(
                                          height: 20.w,
                                          width: 20.w,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                width: 1, color: Colors.black),
                                          ),
                                        ),
                                      ),
                                SizedBox(
                                  width: 10,
                                ),
                                CommonText(
                                  text: "I agree to ",
                                  fontSize: 12.sp,
                                ),
                                CommonText(
                                  text: "terms of use & privacy policy",
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                            Row(
                              children: [
                                Expanded(
                                    child: CustomButton(
                                  onBtnPress: () {
                                    Get.to(OtpscreenView());
                                  },
                                  borderRadius: 5,
                                  buttonText: 'Get OTP',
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
