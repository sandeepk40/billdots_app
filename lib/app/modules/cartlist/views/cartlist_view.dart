import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../controllers/cartlist_controller.dart';

class CartlistView extends GetView<CartlistController> {
  const CartlistView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(CartlistController());
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 15.h,
              ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     Container(
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(40.r),
              //         color: Color(0XFF168495),
              //       ),
              //       child: Padding(
              //         padding:
              //             EdgeInsets.symmetric(vertical: 7.h, horizontal: 7.w),
              //         child: CommonText(
              //           text: "Hellizer",
              //           fontSize: 14.sp,
              //           fontWeight: FontWeight.w400,
              //           fontColor: Colors.white,
              //           letterSpacing: 0.5,
              //         ),
              //       ),
              //     )
              //   ],
              // ),
              // SizedBox(
              //   height: 15.h,
              // ),

              Expanded(
                child: InAppWebView(
                  initialUrlRequest: URLRequest(
                    url: WebUri("https://hellizer.in/"),
                  ),
                  onWebViewCreated: (controller1) {
                    controller.webViewController = controller1;
                  },
                ),
              ),

              // Container(
              //   decoration: BoxDecoration(
              //     color: ConstColor.whiteColor,
              //   ),
              //   child: Column(
              //     children: [
              //       Container(
              //         decoration: BoxDecoration(
              //           color: Color(0XFF168495),
              //         ),
              //         child: Padding(
              //           padding: EdgeInsets.symmetric(horizontal: 15.w),
              //           child: Column(
              //             children: [
              //               SizedBox(
              //                 height: 10.h,
              //               ),
              //               Row(
              //                 mainAxisAlignment:
              //                     MainAxisAlignment.spaceBetween,
              //                 children: [
              //                   Row(
              //                     children: [
              //                       Icon(
              //                         Icons.menu,
              //                         size: 20.h,
              //                         color: ConstColor.whiteColor,
              //                       ),
              //                       SizedBox(
              //                         width: 10.w,
              //                       ),
              //                       CommonText(
              //                         text: "Hellizer",
              //                         fontSize: 22.sp,
              //                         fontWeight: FontWeight.w800,
              //                         fontColor: Colors.white,
              //                         letterSpacing: 0.5,
              //                       ),
              //                     ],
              //                   ),
              //                   Row(
              //                     children: [
              //                       Icon(
              //                         Icons.person,
              //                         size: 20.h,
              //                         color: ConstColor.whiteColor,
              //                       ),
              //                       SizedBox(
              //                         width: 10.w,
              //                       ),
              //                       Icon(
              //                         Icons.badge,
              //                         size: 20.h,
              //                         color: ConstColor.whiteColor,
              //                       ),
              //                     ],
              //                   ),
              //                 ],
              //               ),
              //               SizedBox(
              //                 height: 10.h,
              //               ),
              //               TextFormField(
              //                 decoration: InputDecoration(
              //                   contentPadding: EdgeInsets.symmetric(
              //                       horizontal: 10, vertical: 5),
              //                   hintText:
              //                       "Seach for products,categories,brand",
              //                   suffixIcon: Icon(
              //                     Icons.search,
              //                     color: Color(0XFF168495),
              //                   ),
              //                   hintStyle: TextStyle(
              //                       color: Colors.grey, fontSize: 12.sp),
              //                   fillColor: ConstColor.whiteColor,
              //                   filled: true,
              //                   focusedBorder: OutlineInputBorder(
              //                     borderSide: BorderSide(
              //                       color: Color(0XFF3B3B3B),
              //                     ),
              //                     borderRadius: BorderRadius.circular(50.r),
              //                   ),
              //                   enabledBorder: OutlineInputBorder(
              //                     borderSide: BorderSide(
              //                       color: Color(0XFF3B3B3B),
              //                     ),
              //                     borderRadius: BorderRadius.circular(50.r),
              //                   ),
              //                 ),
              //               ),
              //               sizedBox5
              //             ],
              //           ),
              //         ),
              //       ),
              //       SizedBox(
              //         height: 1,
              //       ),
              //       Padding(
              //         padding: EdgeInsets.symmetric(horizontal: 7.w),
              //         child: Row(
              //           children: [
              //             Expanded(
              //               child: Container(
              //                 decoration:
              //                     BoxDecoration(color: Color(0XFF168495)),
              //                 child: Center(
              //                   child: Padding(
              //                     padding:
              //                         EdgeInsets.symmetric(vertical: 10.h),
              //                     child: CommonText(
              //                       text: "WELCOME TO HELLIZER",
              //                       fontSize: 14.sp,
              //                       fontWeight: FontWeight.w500,
              //                       fontColor: ConstColor.whiteColor,
              //                     ),
              //                   ),
              //                 ),
              //               ),
              //             )
              //           ],
              //         ),
              //       ),
              //       Image.asset('assets/bootstrap-carousel.jpg'),
              //       SizedBox(
              //         height: 20.h,
              //       ),
              //       SizedBox(
              //         height: 80.h,
              //         child: ListView.builder(
              //           itemCount: 5,
              //           shrinkWrap: true,
              //           scrollDirection: Axis.horizontal,
              //           itemBuilder: (context, item) {
              //             return Padding(
              //               padding: EdgeInsets.symmetric(horizontal: 15.r),
              //               child: Column(
              //                 children: [
              //                   CircleAvatar(
              //                       backgroundColor: Color(0XFFEC7F1D),
              //                       radius: 30.r,
              //                       backgroundImage: AssetImage(
              //                           'assets/transitionlayer2b.webp')),
              //                   sizedBox10,
              //                   CommonText(
              //                     text: "Mens Shirt",
              //                     fontSize: 12.sp,
              //                   )
              //                 ],
              //               ),
              //             );
              //           },
              //         ),
              //       ),
              //       SizedBox(
              //         height: 20.h,
              //       ),
              //       Padding(
              //         padding: EdgeInsets.symmetric(horizontal: 15.w),
              //         child: ListView.builder(
              //           itemCount: 7,
              //           padding: EdgeInsets.zero,
              //           physics: NeverScrollableScrollPhysics(),
              //           shrinkWrap: true,
              //           itemBuilder: (context, item) {
              //             return Column(
              //               children: [
              //                 SizedBox(
              //                   height: 10.h,
              //                 ),
              //                 Row(
              //                   mainAxisAlignment:
              //                       MainAxisAlignment.spaceBetween,
              //                   children: [
              //                     Expanded(
              //                       flex: 8,
              //                       child: Row(
              //                         children: [
              //                           Icon(
              //                             Icons.person,
              //                             size: 40,
              //                             color: ConstColor.boldBlackColor,
              //                           ),
              //                           SizedBox(
              //                             width: 15.w,
              //                           ),
              //                           Expanded(
              //                             flex: 6,
              //                             child: CommonText(
              //                               text:
              //                                   "Mens Round Neck Regular Sized T-Shirt",
              //                               fontSize: 12.sp,
              //                               fontWeight: FontWeight.w800,
              //                               fontColor:
              //                                   ConstColor.boldBlackColor,
              //                             ),
              //                           )
              //                         ],
              //                       ),
              //                     ),
              //                     Expanded(
              //                       flex: 3,
              //                       child: Column(
              //                         children: [
              //                           CommonText(
              //                             text: "1",
              //                             fontSize: 10.sp,
              //                             fontWeight: FontWeight.w400,
              //                             fontColor: Colors.grey,
              //                           ),
              //                           SizedBox(
              //                             height: 3.h,
              //                           ),
              //                           Container(
              //                             decoration: BoxDecoration(
              //                                 border: Border.all(
              //                                     width: 1,
              //                                     color: Colors.grey),
              //                                 shape: BoxShape.circle),
              //                             child: Center(
              //                               child: Padding(
              //                                 padding:
              //                                     const EdgeInsets.all(2.0),
              //                                 child: CommonText(
              //                                   text: "XL",
              //                                   fontSize: 10.sp,
              //                                   fontWeight: FontWeight.w400,
              //                                   fontColor: Colors.grey,
              //                                 ),
              //                               ),
              //                             ),
              //                           )
              //                         ],
              //                       ),
              //                     ),
              //                     Expanded(
              //                       flex: 2,
              //                       child: CommonText(
              //                         text: "499",
              //                         fontSize: 14.sp,
              //                         fontWeight: FontWeight.w400,
              //                         fontColor: Color(0XFF5A5A5A),
              //                       ),
              //                     ),
              //                   ],
              //                 ),
              //                 SizedBox(
              //                   height: 10.h,
              //                 ),
              //                 Divider(
              //                   thickness: 1,
              //                   color: Colors.grey,
              //                 )
              //               ],
              //             );
              //           },
              //         ),
              //       )
              //     ],
              //   ),
              // ),
              // SizedBox(
              //   height: 30.h,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
