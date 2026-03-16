import 'package:billdot/common_widgets/common_text.dart';
import 'package:billdot/core/constant/common_method.dart';
import 'package:billdot/core/them/const_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      this.borderRadius = 15,
      this.buttonText,
      this.height = 45,
      this.width,
      this.backgroundColor = Colors.green,
      this.textColor = ConstColor.whiteColor,
      this.fontSize,
      required this.onBtnPress,
      this.borderColor,
      this.fontWeight = FontWeight.w600,
      this.widget,
      this.padding,
      this.isShadow = true,
      this.isLoading = false,
      this.borderWidth});
  final double borderRadius;
  final String? buttonText;
  final double height;
  final double? width;
  final double? borderWidth;
  final Color backgroundColor;
  final Color textColor;
  final Color? borderColor;
  final double? fontSize;
  final void Function()? onBtnPress;
  final FontWeight fontWeight;
  final Widget? widget;
  final EdgeInsetsGeometry? padding;
  final bool isShadow;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    var pad = ((MediaQuery.of(context).size.width * 0.45) / 2);
    return InkWell(
      onTap: onBtnPress,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        // height: height,
        width: width,
        decoration: BoxDecoration(
            color: isLoading ? Colors.green.shade900 : backgroundColor,
            border: isLoading
                ? Border.all(color: Colors.green.shade900)
                : Border.all(
                    width: borderWidth ?? 2,
                    color: borderColor ?? backgroundColor),
            borderRadius: BorderRadius.circular(borderRadius)),
        // alignment: Alignment.center,
        padding: padding ??
            EdgeInsets.symmetric(
                horizontal: Responsive.isTablet ? (pad / 2) : 40, vertical: 13),
        child: widget ??
            CommonText(
              text: buttonText ?? '',
              fontColor: textColor,
              textAlign: TextAlign.center,
              fontSize: fontSize ?? 16.w,
              fontWeight: fontWeight,
              maxLine: 1,
            ),
      ),
    );
  }
}
