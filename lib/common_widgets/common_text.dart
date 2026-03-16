import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/constant/app_constant.dart';
import '../core/them/const_color.dart';

class CommonText extends Text {
  CommonText(
      {super.key,
      required String text,
      Color? fontColor,
      double? fontSize,
      int? maxLine,
      TextOverflow? overflow,
      TextAlign? textAlign,
      TextDecoration? textDecoration,
      FontWeight? fontWeight,
      String? fontFamily,
      double? letterSpacing})
      : super(text,
            softWrap: true,
            overflow: overflow,
            maxLines: maxLine,
            style: TextStyle(
                decorationColor: fontColor ?? ConstColor.boldBlackColor,
                letterSpacing: letterSpacing ?? 0,
                decoration: textDecoration ?? TextDecoration.none,
                height: 0,
                fontSize: fontSize ?? 14.w,
                color: fontColor ?? ConstColor.boldBlackColor,
                fontWeight: fontWeight ?? FontWeight.w400,
                fontFamily: fontFamily ?? FontConst.museoSans),
            textAlign: textAlign);
}
