import 'package:billdot/app/modules/orderconfirmation/views/orderconfirmation_view.dart';
import 'package:billdot/common_widgets/custom_button.dart';
import 'package:billdot/core/them/const_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../common_widgets/common_text.dart';
import '../../../../helper/shared_preferences_service.dart';
import '../../orderreview/views/order_review_view.dart';
import '../controllers/scanpage_controller.dart';

class ScanpageView extends GetView<ScanpageController> {
  const ScanpageView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(ScanpageController());
    return GetBuilder<ScanpageController>(builder: (controller) {
      return Scaffold(
        body: Container(
          height: Get.height,
          decoration: BoxDecoration(
            color: ConstColor.appBackgroundColor,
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
                                width: 5.w,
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
                    height: 40.h,
                  ),
                  Center(
                    child: CommonText(
                      text: "SCAN BARCODE HERE",
                      fontSize: 27.sp,
                      fontWeight: FontWeight.w800,
                      fontColor: ConstColor.whiteColor,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                          color: ConstColor.whiteColor,
                          borderRadius: BorderRadius.circular(20.r)),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 10.h,
                          ),
                          Padding(
                            padding: EdgeInsets.all(10.r),
                            child: Container(
                              decoration: BoxDecoration(
                                  color: ConstColor.appBackgroundColor,
                                  borderRadius: BorderRadius.circular(20.r)),
                              child: Padding(
                                padding: EdgeInsets.all(20.r),
                                child: Container(
                                  decoration: BoxDecoration(
                                      color: ConstColor.whiteColor,
                                      borderRadius:
                                          BorderRadius.circular(20.r)),
                                  child: Padding(
                                    padding: EdgeInsets.all(12.r),
                                    child: controller.qrEnable
                                        ? SizedBox(
                                            height: 200.h,
                                            width: Get.width,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              child: MobileScanner(
                                                fit: BoxFit.cover,
                                                onDetect:
                                                    (BarcodeCapture capture) {
                                                  final List<Barcode> barcodes =
                                                      capture.barcodes;
                                                  for (final barcode
                                                      in barcodes) {
                                                    if (barcode.rawValue !=
                                                        null) {
                                                      final String code =
                                                          barcode.rawValue!;
                                                      ScaffoldMessenger.of(
                                                              context)
                                                          .showSnackBar(
                                                        SnackBar(
                                                            content: Text(
                                                                'Scanned: $code')),
                                                      );
                                                    }
                                                  }
                                                },
                                              ),
                                            ),
                                          )
                                        : GestureDetector(
                                            onTap: () {
                                              controller.chnageMethod();
                                            },
                                            child: Icon(
                                              FontAwesomeIcons.barcode,
                                              size: 200.r,
                                              color: ConstColor.appBackgroundColor,
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          controller.qrEnable
                              ? CustomButton(
                                  onBtnPress: () {
                                    controller.updateAddToCardList();
                                    // Get.to(OrderconfirmationView());
                                  },
                                  borderRadius: 15,
                            height: 40,
                            width: 120,
                                  buttonText: "Add to cart",
                                  fontWeight: FontWeight.w700,
                                  textColor: Color(0XFF0A423E),
                                  fontSize: 12.sp,
                                  backgroundColor: Color(0XFFDF5453),
                                )
                              : Center(
                                  child: CommonText(
                                    textAlign: TextAlign.center,
                                    text:
                                        "Open your camera or barcode scanner app.",
                                    fontSize: 14.sp,
                                    fontColor: Color(0xFF043331),
                                  ),
                                ),
                          SizedBox(
                            height: 15.h,
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Visibility(
                    visible: controller.cartList.isNotEmpty,
                    child: CustomButton(
                      onBtnPress: () {
                        controller.chnageMethod();
                        Get.to(BagScreen());
                      },
                      height: 60,
                      // width: 120,
                      borderRadius: 15,
                      widget: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CommonText(
                                text: controller.cartList.length.toString(),
                                fontWeight: FontWeight.w700,
                                fontColor: Color(0XFF0A423E),
                                fontSize: 16.w,
                                textAlign: TextAlign.center,
                                maxLine: 1,
                              ),
                              SizedBox(width: 8,),
                              CommonText(
                                text: 'items added',
                                fontWeight: FontWeight.w700,
                                fontColor: Color(0XFF0A423E),
                                fontSize: 16.w,
                                textAlign: TextAlign.center,
                                maxLine: 1,
                              ),
                              SizedBox(width: 20),
                              Container(
                                decoration: const BoxDecoration(
                                  color: Colors.white, // red background
                                  shape: BoxShape.circle,
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.arrow_forward,
                                    color: Colors.black,
                                    size: 20  ,
                                  ),
                                ),
                              )
                            ],
                          ),
                          CommonText(
                            text: 'Yay! You have unclocked flat 16% OFF on purchases 2499',
                            fontWeight: FontWeight.w700,
                            fontColor: Color(0XFF0A423E),
                            fontSize: 10.w,
                            textAlign: TextAlign.center,
                            maxLine: 1,
                          ),
                        ],
                      ),
                      buttonText: "items added",
                      fontWeight: FontWeight.w700,
                      textColor: Color(0XFF0A423E),
                      fontSize: 16.sp,
                      backgroundColor: Color(0XFFDF5453),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Center(
                    child: CommonText(
                      textAlign: TextAlign.center,
                      text: "More inform ation at www.scaniva.com",
                      fontSize: 10.sp,
                      fontColor: ConstColor.whiteColor,
                    ),
                  ),
                  SizedBox(
                    height: 60.h,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
