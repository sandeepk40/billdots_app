import 'package:billdot/common_widgets/common_text.dart';
import 'package:billdot/core/them/const_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/cashscreen_controller.dart';

class CashscreenView extends GetView<CashscreenController> {
  const CashscreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                decoration: BoxDecoration(
                  color: ConstColor.whiteColor,
                ),
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0XFF3B0050),
                      ),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 60.h,
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 10.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Get.back();
                                  },
                                  child: Icon(
                                    Icons.arrow_back_ios,
                                    size: 30,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CommonText(
                                          text: "CASH LOAN",
                                          fontSize: 12.sp,
                                          fontColor: ConstColor.whiteColor,
                                        ),
                                        SizedBox(
                                          height: 10.h,
                                        ),
                                        CommonText(
                                          text: "Get Instant cash upto",
                                          fontSize: 12.sp,
                                          fontColor: ConstColor.whiteColor,
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Image.asset(
                                      'assets/logo.png',
                                      height: 100.w,
                                      width: 100.w,
                                      fit: BoxFit.cover,
                                    ),
                                  ],
                                ),
                                CommonText(
                                  text: "INR 20,00,000.00",
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                  fontColor: ConstColor.whiteColor,
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                Container(
                                  width: 150.w,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(5.r)),
                                  child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 10.h),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CommonText(
                                          text: "Get cash",
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w700,
                                        ),
                                        SizedBox(
                                          width: 10.w,
                                        ),
                                        Icon(
                                          Icons.forward,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Row(
                                  children: [
                                    CommonText(
                                      text:
                                          'You will be redirected to Navi Finserv website',
                                      fontSize: 8.sp,
                                      fontColor: Colors.white30,
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                          Divider(
                            thickness: 1,
                            color: Colors.white30,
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
                                                  width: 1, color: Colors.grey),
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
            ),
          ),
          SizedBox(
            height: 30.h,
          ),
        ],
      ),
    );
  }
}
