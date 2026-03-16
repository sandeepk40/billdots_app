import 'package:billdot/core/them/const_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

var alertStyle = AlertStyle(
  animationType: AnimationType.grow,
  isCloseButton: false,
  isOverlayTapDismiss: false,
  isButtonVisible: false,
  backgroundColor: Colors.white,
  buttonAreaPadding: EdgeInsets.zero,
  alertPadding: EdgeInsets.zero,
  descStyle: TextStyle(
    fontWeight: FontWeight.w400,
    fontSize: 14.sp,
    color: ConstColor.boldBlackColor,
  ),
  descTextAlign: TextAlign.center,
  animationDuration: const Duration(milliseconds: 400),
  alertBorder: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10.0),
    side: const BorderSide(
      color: Colors.grey,
    ),
  ),
  titleStyle:
      TextStyle(fontWeight: FontWeight.w700, fontSize: 20, color: Colors.black),
  alertAlignment: Alignment.center,
);
