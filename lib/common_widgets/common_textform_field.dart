import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../core/constant/app_constant.dart';
import '../core/them/const_color.dart';

class CommonTextFormField extends StatelessWidget {
  const CommonTextFormField(
      {super.key,
      this.controller,
      this.hintText,
      this.prefixIcon,
      this.suffixIcon,
      this.contentPadding,
      this.validator,
      this.keyboardType,
      this.maxLines = 1,
      this.onChanged,
      this.isReadOnly = false,
      this.textInputAction = TextInputAction.next,
      this.fillColor,
      this.maxLength,
      this.textCapitalization = TextCapitalization.none,
      this.textInputFormatter,
      this.labelText,
      this.obscureText,
      this.fontSize,
      this.hintFontWeight,
      this.fontColor,
      this.isMandatory = true,
      this.borderColor,
      this.hintFontColor,
      this.borderWidth,
      this.focusNode,
      this.enabled = true,
      this.dividerEnabled = false,
      this.textFieldTextAlign,
      this.enableInteractiveSelection,
      this.autovalidate = true,
      this.isDisable = false,
      this.isOutSideTap = true,
      this.borderRadius});

  final TextEditingController? controller;

  final Function(String)? onChanged;

  final String? hintText;

  final Widget? prefixIcon;

  final Widget? suffixIcon;

  final String? Function(String?)? validator;

  final EdgeInsetsGeometry? contentPadding;

  final Color? fontColor;
  final Color? hintFontColor;

  final int? maxLines;

  final bool isReadOnly;
  final bool enabled;
  final bool dividerEnabled;

  final TextInputAction? textInputAction;

  final TextInputType? keyboardType;

  final Color? fillColor;

  final int? maxLength;

  final TextCapitalization textCapitalization;

  final List<TextInputFormatter>? textInputFormatter;

  final String? labelText;

  final bool? obscureText;

  final bool isMandatory;

  final double? fontSize;

  final Color? borderColor;

  final FontWeight? hintFontWeight;
  final TextAlign? textFieldTextAlign;

  final double? borderWidth;
  final FocusNode? focusNode;
  final bool autovalidate;
  final BorderRadius? borderRadius;
  final bool? enableInteractiveSelection;
  final bool isDisable;
  final bool isOutSideTap;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(
          fontFamily: FontConst.museoSans,
          color: isDisable
              ? ConstColor.hintTextColor
              : fontColor ?? ConstColor.boldBlackColor,
          fontSize: 14.w, // textSize14Px,
          fontWeight: FontWeight.w400),
      enabled: enabled,
      controller: controller,
      validator: validator,
      autofocus: false,
      maxLines: maxLines,
      onChanged: onChanged,
      readOnly: isReadOnly,
      maxLength: maxLength,
      enableInteractiveSelection: enableInteractiveSelection,
      focusNode: focusNode,
      textInputAction: textInputAction,
      onTapOutside: (event) {
        if (isOutSideTap) {
          FocusScope.of(context).unfocus();
        }
      },
      keyboardType: keyboardType ?? TextInputType.multiline,
      autovalidateMode: autovalidate
          ? AutovalidateMode.onUserInteraction
          : AutovalidateMode.disabled,
      textCapitalization: textCapitalization,
      textAlign: textFieldTextAlign ?? TextAlign.start,
      inputFormatters: textInputFormatter,
      obscureText: obscureText ?? false,
      cursorColor: ConstColor.mainColor,
      onFieldSubmitted: (val) {},
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelText: labelText,
        labelStyle: TextStyle(
          color: hintFontColor ?? ConstColor.greenThemeColor,
          fontSize: fontSize ?? 18.w,
          fontWeight: hintFontWeight ?? FontWeight.w400,
          fontFamily: FontConst.museoSans,
        ),
        fillColor: isDisable
            ? ConstColor.disableDropDownColor.withValues(alpha: 0.2)
            : fillColor ?? Colors.transparent,
        filled: true,
        contentPadding: contentPadding ?? EdgeInsets.symmetric(vertical: 7.h),
        hintStyle: TextStyle(
          color: hintFontColor ?? ConstColor.whiteColor,
          fontSize: fontSize ?? 14.w,
          fontWeight: hintFontWeight ?? FontWeight.w400,
          fontFamily: FontConst.museoSans,
        ),
        errorMaxLines: 2,
        errorStyle: TextStyle(
          color: ConstColor.errorBorderColor,
          fontSize: fontSize ?? 14.w,
          fontWeight: hintFontWeight ?? FontWeight.w400,
          fontFamily: FontConst.museoSans,
        ),
        hintText: hintText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        focusedBorder: UnderlineInputBorder(
          borderSide: Get.size.shortestSide < 600
              ? BorderSide(
                  color: borderColor ?? ConstColor.whiteColor,
                  width: borderWidth ?? 1.h)
              : BorderSide(
                  color: borderColor ?? ConstColor.whiteColor,
                  width: borderWidth ?? 1.h),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: Get.size.shortestSide < 600
              ? BorderSide(
                  color: borderColor ?? ConstColor.whiteColor,
                  width: borderWidth ?? 1.h)
              : BorderSide(
                  color: borderColor ?? ConstColor.whiteColor,
                  width: borderWidth ?? 1.h),
        ),
        errorBorder: UnderlineInputBorder(
          borderSide: Get.size.shortestSide < 600
              ? BorderSide(
                  color: borderColor ?? ConstColor.errorBorderColor,
                  width: borderWidth ?? 1.h)
              : BorderSide(
                  color: borderColor ?? ConstColor.errorBorderColor,
                  width: borderWidth ?? 1.h),
        ),
        focusedErrorBorder: UnderlineInputBorder(
          borderSide: Get.size.shortestSide < 600
              ? BorderSide(
                  color: borderColor ?? ConstColor.errorBorderColor,
                  width: borderWidth ?? 1.h)
              : BorderSide(
                  color: borderColor ?? ConstColor.errorBorderColor,
                  width: borderWidth ?? 1.h),
        ),
      ),
      onSaved: (val) {},
    );
  }
}
