import 'package:billdot/app/modules/loanscreen/views/loanscreen_view.dart';
import 'package:billdot/common_widgets/common_text.dart';
import 'package:billdot/core/them/const_color.dart';
import 'package:billdot/helper/shared_preferences_service.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../cartlist/views/cartlist_view.dart';
import '../../scanpage/views/scanpage_view.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());
    return GetBuilder<HomeController>(builder: (context) {
      return Scaffold(
        body: Container(
          height: Get.height,
          decoration: BoxDecoration(
            color: ConstColor.appBackgroundColor,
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonText(
                            text: "Welcome",
                            fontSize: 14.sp,
                            fontColor: ConstColor.whiteColor,
                            fontWeight: FontWeight.w400,
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          CommonText(
                            text: SharedPrefs.getString("DisplayName"),
                            fontSize: 18.sp,
                            fontColor: ConstColor.whiteColor,
                            fontWeight: FontWeight.w800,
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          Row(
                            children: [
                              Icon(
                                FontAwesomeIcons.solidWebAwesome,
                                color: ConstColor.whiteColor,
                                size: 18.sp,
                              ),
                              SizedBox(
                                width: 10.w,
                              ),
                              CommonText(
                                text: "Priority",
                                fontSize: 14.sp,
                                fontColor: ConstColor.whiteColor,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          )
                        ],
                      ),
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 25.r,
                        child: Center(
                          child: Icon(
                            Icons.person,
                            color: ConstColor.boldBlackColor,
                            size: 30.sp,
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    children: [
                      Expanded(
                          child: CarouselSlider(
                        options: CarouselOptions(
                            viewportFraction: 1, autoPlay: true),
                        items: controller.imgList
                            .map((item) => Center(
                                child: Image.asset(item,
                                    fit: BoxFit.cover, width: 1000)))
                            .toList(),
                      )

                          //  Image.asset(
                          //     "assets/Screenshot 2025-03-27 221716.png")
                          // Container(
                          //   decoration: BoxDecoration(
                          //     borderRadius: BorderRadius.circular(12.r),
                          //     gradient: LinearGradient(
                          //       begin: Alignment.topLeft,
                          //       end: Alignment.bottomRight,
                          //       stops: [0.25, 1],
                          //       colors: [
                          //         Color(0xFF0D9EA8),
                          //         Color(0xFF74D45E),

                          //         // Bluish green shade
                          //       ],
                          //     ),
                          //   ),
                          //   child: Padding(
                          //     padding: EdgeInsets.symmetric(
                          //         horizontal: 16.sp, vertical: 22.sp),
                          //     child: Column(
                          //       children: [
                          //         Row(
                          //           mainAxisAlignment:
                          //               MainAxisAlignment.spaceBetween,
                          //           children: [
                          //             Column(
                          //               crossAxisAlignment:
                          //                   CrossAxisAlignment.start,
                          //               children: [
                          //                 CommonText(
                          //                   text: "\$5,500.50",
                          //                   fontSize: 22.sp,
                          //                   fontColor: ConstColor.whiteColor,
                          //                   fontWeight: FontWeight.w700,
                          //                 ),
                          //                 SizedBox(
                          //                   height: 5.h,
                          //                 ),
                          //                 CommonText(
                          //                   text: "Balance",
                          //                   fontSize: 14.sp,
                          //                   fontColor: ConstColor.whiteColor,
                          //                   fontWeight: FontWeight.w400,
                          //                 ),
                          //               ],
                          //             ),
                          //             Image.asset(
                          //               'assets/logo.png',
                          //               height: 70.w,
                          //               width: 70.w,
                          //               fit: BoxFit.cover,
                          //             )
                          //           ],
                          //         ),
                          //         SizedBox(
                          //           height: 15.h,
                          //         ),
                          //         Row(
                          //           mainAxisAlignment:
                          //               MainAxisAlignment.spaceBetween,
                          //           children: [
                          //             Column(
                          //               crossAxisAlignment:
                          //                   CrossAxisAlignment.start,
                          //               children: [
                          //                 CommonText(
                          //                   text: "****",
                          //                   fontSize: 14.sp,
                          //                   fontColor: ConstColor.whiteColor,
                          //                   fontWeight: FontWeight.w400,
                          //                 ),
                          //                 SizedBox(
                          //                   height: 5.h,
                          //                 ),
                          //                 CommonText(
                          //                   text: "123-456-7890",
                          //                   fontSize: 14.sp,
                          //                   fontColor: ConstColor.whiteColor,
                          //                   fontWeight: FontWeight.w400,
                          //                 ),
                          //               ],
                          //             ),
                          //             Column(
                          //               crossAxisAlignment:
                          //                   CrossAxisAlignment.start,
                          //               children: [
                          //                 CommonText(
                          //                   text: "Fouget Bank",
                          //                   fontSize: 12.sp,
                          //                   fontColor: ConstColor.whiteColor,
                          //                   fontWeight: FontWeight.w600,
                          //                 ),
                          //                 SizedBox(
                          //                   height: 2.h,
                          //                 ),
                          //                 CommonText(
                          //                   text: "Credit Card",
                          //                   fontSize: 12.sp,
                          //                   fontColor: ConstColor.whiteColor,
                          //                   fontWeight: FontWeight.w400,
                          //                 ),
                          //               ],
                          //             ),
                          //           ],
                          //         )
                          //       ],
                          //     ),
                          //   ),
                          // ),
                          )
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    children: [
                      Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                color: Color(0XFF3B3B3B),
                                borderRadius: BorderRadius.circular(12.r)),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Icon(
                                FontAwesomeIcons.sackDollar,
                                color: ConstColor.whiteColor,
                                size: 25.sp,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          CommonText(
                            text: 'Rewards',
                            fontSize: 12.sp,
                            fontColor: ConstColor.whiteColor,
                            fontWeight: FontWeight.w400,
                          )
                        ],
                      ),
                      SizedBox(
                        width: 15.sp,
                      ),
                      Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.to(LoanscreenView());
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Color(0XFF3B3B3B),
                                  borderRadius: BorderRadius.circular(12.r)),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Icon(
                                  FontAwesomeIcons.handHoldingDollar,
                                  color: ConstColor.whiteColor,
                                  size: 30.sp,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          CommonText(
                            text: 'Loan',
                            fontSize: 12.sp,
                            fontColor: ConstColor.whiteColor,
                            fontWeight: FontWeight.w400,
                          )
                        ],
                      ),
                      SizedBox(
                        width: 15.sp,
                      ),
                      Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.to(ScanpageView());
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Color(0XFF3B3B3B),
                                  borderRadius: BorderRadius.circular(12.r)),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Icon(
                                  Icons.qr_code_scanner_sharp,
                                  size: 30.sp,
                                  color: ConstColor.whiteColor,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          CommonText(
                            text: 'Scan',
                            fontSize: 12.sp,
                            fontColor: ConstColor.whiteColor,
                            fontWeight: FontWeight.w400,
                          )
                        ],
                      ),
                      SizedBox(
                        width: 15.sp,
                      ),
                      Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                color: Color(0XFF3B3B3B),
                                borderRadius: BorderRadius.circular(12.r)),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Icon(
                                Icons.swap_horiz,
                                size: 35.sp,
                                color: ConstColor.whiteColor,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          CommonText(
                            text: 'Swap',
                            fontSize: 12.sp,
                            fontColor: ConstColor.whiteColor,
                            fontWeight: FontWeight.w400,
                          )
                        ],
                      ),
                      SizedBox(
                        width: 15.sp,
                      ),
                      Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                color: Color(0XFF3B3B3B),
                                borderRadius: BorderRadius.circular(12.r)),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Icon(
                                Icons.more_horiz,
                                size: 30.sp,
                                color: ConstColor.whiteColor,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 5.h,
                          ),
                          CommonText(
                            text: 'More',
                            fontSize: 12.sp,
                            fontColor: ConstColor.whiteColor,
                            fontWeight: FontWeight.w400,
                          )
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          style: TextStyle(
                              fontSize: 14.sp, color: ConstColor.whiteColor),
                          decoration: InputDecoration(
                            hintText: "Seach Here",
                            suffixIcon: Icon(
                              Icons.search,
                              color: Colors.white24,
                            ),
                            hintStyle: TextStyle(
                                color: Colors.white24, fontSize: 12.sp),
                            fillColor: Color(0XFF1F1F1F),
                            filled: true,
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0XFF3B3B3B),
                              ),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0XFF3B3B3B),
                              ),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 12.h,
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: Color(0XFF3B3B3B),
                            borderRadius: BorderRadius.circular(12.r)),
                        child: Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: Icon(
                            FontAwesomeIcons.sliders,
                            size: 20.sp,
                            color: ConstColor.whiteColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonText(
                        text: 'Available Brands',
                        fontSize: 12.sp,
                        fontColor: ConstColor.whiteColor,
                        fontWeight: FontWeight.w400,
                      ),
                      Row(
                        children: [
                          CommonText(
                            text: 'Sort by ',
                            fontSize: 12.sp,
                            fontColor: Colors.white24,
                            fontWeight: FontWeight.w400,
                          ),
                          CommonText(
                            text: ' Latest',
                            fontSize: 12.sp,
                            fontColor: ConstColor.whiteColor,
                            fontWeight: FontWeight.w400,
                          )
                        ],
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  ListView.builder(
                      itemCount: 5,
                      padding: EdgeInsets.only(bottom: 50),
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, item) {
                        return Column(
                          children: [
                            SizedBox(
                              height: 10.h,
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(CartlistView());
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 30,
                                        backgroundImage: AssetImage(
                                          item % 2 == 0
                                              ? 'assets/Screenshot 2025-03-30 092941.png'
                                              : 'assets/WhatsApp Image 2025-03-30 at 09.01.35.jpeg', // Replace with your image URL
                                        ),
                                      ),
                                      // Icon(
                                      //   Icons.person,
                                      //   size: 40,
                                      //   color: ConstColor.whiteColor,
                                      // ),
                                      SizedBox(
                                        width: 15.w,
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CommonText(
                                            text: "Hellizer Shirts",
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w800,
                                            fontColor: ConstColor.whiteColor,
                                          ),
                                          SizedBox(
                                            height: 5.h,
                                          ),
                                          CommonText(
                                              text: "May 4th, 2024",
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              fontColor: Colors.white24)
                                        ],
                                      )
                                    ],
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(CartlistView());
                                    },
                                    child: CommonText(
                                      text: "Cart List",
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      fontColor: ConstColor.whiteColor,
                                    ),
                                  ),
                                  CommonText(
                                      text: "Success",
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                      fontColor: Color(0XFF74CB55)),
                                ],
                              ),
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
                      })
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
