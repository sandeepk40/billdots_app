import 'package:billdot/common_widgets/common_text.dart';
import 'package:billdot/core/constant/common_method.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../core/constant/app_constant.dart';
import '../core/them/const_color.dart';

class CommonDialog extends StatelessWidget {
  const CommonDialog(
      {super.key,
      this.isTitleAlign = true,
      this.contentTextAlign,
      this.content,
      this.title,
      this.actions,
      this.contentString,
      this.actionsAlignment,
      this.onClose});
  final bool? isTitleAlign;
  final TextAlign? contentTextAlign;
  final Widget? content;
  final Widget? title;
  final String? contentString;
  final List<Widget>? actions;
  final MainAxisAlignment? actionsAlignment;
  final void Function()? onClose;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: ConstColor.whiteColor,
      backgroundColor: ConstColor.whiteColor,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: ConstColor.suffixColor.withOpacity(0.3))),
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      titlePadding: EdgeInsets.only(left: 20.w, top: 20.h, right: 20.w),
      actionsPadding: EdgeInsets.only(left: 20.w, bottom: 20.h, right: 20.w),
      title: Stack(
        alignment: Alignment.centerRight,
        children: [
          title ?? const SizedBox(),
          GestureDetector(
              onTap: onClose ??
                  () {
                    Get.back();
                  },
              child: Icon(Icons.close)),
        ],
      ),
      content: SizedBox(
        width: Responsive.isTablet ? Get.width * 0.45 : Get.width,
        child: content ??
            CommonText(
              text: contentString ?? "",
              fontSize: 14.sp,
              textAlign: contentTextAlign,
              fontColor: ConstColor.greyColor,
              fontWeight: FontWeight.w300,
              fontFamily: FontConst.museoSans,
            ),
      ),
      actionsAlignment: actionsAlignment ?? MainAxisAlignment.center,
      actions: actions,
    );
  }
}
