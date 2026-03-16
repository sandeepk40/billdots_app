import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../common_widgets/common_text.dart';
import '../core/them/const_color.dart';
class OnboardingScreenWidget extends StatelessWidget {
  final String header;
  final String description;
  final String imageUrl;

  OnboardingScreenWidget({required this.header,required this.description,required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0xFF446078),
            Color(0xFF446078),
            Color(0xFF446078),
            Color(0xFF446078),
            Color(0xFF446078),
            Color(0xFF446078),
            Color(0xFF446078),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 50.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/app_transparent.png',
                height: 200.w,
                width: 200.w,
              ),
            ],
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: CommonText(
              text: header,
              fontSize: 22.sp,
              fontColor: ConstColor.whiteColor,
              fontWeight: FontWeight.w800,
            ),
          ),
          Spacer(),
          Container(
            padding: EdgeInsets.only(left: 15, right: 15),
            child: Center(
              child: CommonText(
                text: description,
                textAlign: TextAlign.center,
                fontSize: 15.w,
                fontColor: ConstColor.whiteColor,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Spacer(),
          ClipRRect(
            borderRadius: BorderRadius.circular(70),
            child: Image.asset(
              imageUrl,
              height: MediaQuery.of(context).size.height / 2.5,
              width: MediaQuery.of(context).size.width,
            ),
          ),
          Spacer(),
        ],
      ),
    );
  }
}
