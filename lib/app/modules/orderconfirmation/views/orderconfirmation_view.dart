import 'package:billdot/common_widgets/common_text.dart';
import 'package:billdot/core/them/const_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/orderconfirmation_controller.dart';

class OrderconfirmationView extends GetView<OrderconfirmationController> {
  const OrderconfirmationView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            // stops: [1, 0.3, 0.5, 0.5, 0.8, 0, 1, 1],
            colors: [
              Color(0xFF2D6461),
              Color(0xFF44756F),
              Color(0xFF477871),
              Color(0xFF174946),
              Color(0xFF144644),
              Color(0xFF124441),
              Color(0xFF022E2D),
              Color(0xFF083936),
              Color(0xFF053331),
              Color(0xFF043331),
            ],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 60.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40.r),
                        color: Color(0XFF2B828A),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: 7.h, horizontal: 7.w),
                        child: CommonText(
                          text: "Order Confirmation",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          fontColor: Colors.white60,
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 40.h,
                ),
                Container(
                  decoration: BoxDecoration(
                      color: ConstColor.whiteColor,
                      borderRadius: BorderRadius.circular(20.r)),
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topRight,
                              end: Alignment.bottomLeft,
                              // stops: [1, 0.3, 0.5, 0.5, 0.8, 0, 1, 1],
                              colors: [
                                Color(0xFFF0D960),
                                Color(0xFF15C1DA),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20.r)),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 10.h,
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.qr_code,
                                  size: 100.h,
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          CommonText(
                                            text: "Payment Successful!",
                                            fontSize: 14.sp,
                                            fontColor: ConstColor.whiteColor,
                                            fontWeight: FontWeight.w700,
                                          ),
                                          SizedBox(
                                            width: 5.w,
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Color(0XFF15BC11)),
                                            child: Center(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(3.0),
                                                child: Icon(
                                                  Icons.check,
                                                  size: 20.sp,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5.h,
                                      ),
                                      CommonText(
                                        text:
                                            "Kindly check order details before  checkout",
                                        fontSize: 10.sp,
                                        fontColor: Color(0XFF889D8E),
                                        fontWeight: FontWeight.w400,
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      Center(
                                        child: Icon(
                                          Icons.trolley,
                                          size: 40.w,
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              CommonText(
                                                text: "Date",
                                                fontSize: 10.sp,
                                                fontColor: Color(0XFF889D8E),
                                                fontWeight: FontWeight.w400,
                                              ),
                                              CommonText(
                                                text: "15 JUNE 2025",
                                                fontSize: 12.sp,
                                                fontColor:
                                                    ConstColor.whiteColor,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Center(
                                                child: CommonText(
                                                  text: "Total",
                                                  fontSize: 10.sp,
                                                  fontColor: Color(0XFF889D8E),
                                                  fontWeight: FontWeight.w400,
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                              CommonText(
                                                text: "16890.00",
                                                fontSize: 12.sp,
                                                fontColor:
                                                    ConstColor.whiteColor,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ],
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 12.w,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        child: ListView.builder(
                          itemCount: 7,
                          padding: EdgeInsets.zero,
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, item) {
                            return Column(
                              children: [
                                SizedBox(
                                  height: 10.h,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 8,
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.person,
                                            size: 40,
                                            color: ConstColor.boldBlackColor,
                                          ),
                                          SizedBox(
                                            width: 15.w,
                                          ),
                                          Expanded(
                                            flex: 6,
                                            child: CommonText(
                                              text:
                                                  "Mens Round Neck Regular Sized T-Shirt",
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w800,
                                              fontColor:
                                                  ConstColor.boldBlackColor,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 3,
                                      child: Column(
                                        children: [
                                          CommonText(
                                            text: "1",
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w400,
                                            fontColor: Colors.grey,
                                          ),
                                          SizedBox(
                                            height: 3.h,
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                    width: 1,
                                                    color: Colors.grey),
                                                shape: BoxShape.circle),
                                            child: Center(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(2.0),
                                                child: CommonText(
                                                  text: "XL",
                                                  fontSize: 10.sp,
                                                  fontWeight: FontWeight.w400,
                                                  fontColor: Colors.grey,
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: CommonText(
                                        text: "499",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        fontColor: Color(0XFF5A5A5A),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Divider(
                                  thickness: 1,
                                  color: Colors.grey,
                                )
                              ],
                            );
                          },
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 30.h,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
