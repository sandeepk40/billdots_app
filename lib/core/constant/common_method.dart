import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../common_widgets/common_text.dart';
import '../them/const_color.dart';
import 'app_constant.dart';

num getSize({required num value}) {
  var v = 17.h / 45;
  return (value * v).h;
}

num getFontSize({required int value}) {
  var v = 15 / 40;
  return (value * v);
}

// double getFontSize({required num value}) {
//   var v = 17.spMin / 45;
//   return ((value) * v).spMin;
// }

class Responsive {
  static bool isTablet = false;
  // This isMobile, isTablet, isDesktop help us later
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.shortestSide < 726;

  void isTab(BuildContext context) {
    isTablet = MediaQuery.of(context).size.shortestSide >= 726;
    if (!isTablet) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    }
  }
}

Color getColorHexColor(int hex) {
  return Color(int.parse("0xff$hex"));
}

void commonSnackBar(
    {BuildContext? context,
    required String message,
    Color? backgroundColor,
    Duration? duration,
    Duration? animationDuration,
    SnackPosition? snackPosition,
    Widget? icon,
    EdgeInsets? padding,
    double? borderRadius,
    EdgeInsets? margin}) {
  ScaffoldMessenger.of(context ?? Get.context!)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        backgroundColor: backgroundColor ?? Colors.grey,
        duration: const Duration(milliseconds: 1500),
        content: CommonText(
          text: message,
          fontWeight: FontWeight.w300,
          fontFamily: FontConst.museoSans,
          fontColor: ConstColor.whiteColor,
        ),
      ),
    );
}

class CustomRangeTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text == '') {
      return const TextEditingValue();
    } else if (int.parse(newValue.text) < 1) {
      return const TextEditingValue().copyWith(text: '0');
    }

    return int.parse(newValue.text) > 60
        ? const TextEditingValue().copyWith(text: '59')
        : newValue;
  }
}

class CustomRangeHoursInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text == '') {
      return const TextEditingValue();
    } else if (int.parse(newValue.text) < 1) {
      return const TextEditingValue().copyWith(text: '1');
    }

    return newValue;
  }
}

String getHoursFromDouble(int sec) {
  print(sec);
  Duration duration = Duration(seconds: sec);
  // String strDigits(int n) => n.toString().padLeft(2, '0');
  // final hours = strDigits(duration.inHours);
  // final minutes = strDigits((duration.inMinutes).remainder(60));

  // final seconds = strDigits(duration.inSeconds.remainder(60));
  // Format each part (hours, minutes, seconds) to have appropriate digits
  String hours = (duration.inHours).toString();
  String minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
  String seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');

  // // Convert double to Duration

  // int hours = decimalNumber.floor();
  // int minutes = ((decimalNumber * 100) % 100).round();

  // if (minutes >= 60) {
  //   hours++;
  //   minutes = 0;
  // }

  // String hourString = hours.toString().isEmpty
  //     ? "00"
  //     : hours.toString().length == 1
  //         ? "0$hours"
  //         : hours.toString();
  // String minuteString = minutes.toString().isEmpty
  //     ? "00"
  //     : minutes.toString().length == 1
  //         ? "0$minutes"
  //         : minutes.toString();

  // Duration duration = Duration(hours: hours, minutes: minutes);

  // // Create a DateTime with a dummy date (January 1, 1970)
  // DateTime dateTime = DateTime(1970, 1, 1).add(duration);

  // // Format the DateTime to the desired string format
  // String formattedTime = DateFormat.Hm().format(dateTime);

  return "$hours:$minutes:$seconds"; // Output: 12:15
}

Duration getTimeFromSecond(int seconds) {
  // double decimalNumber = 12.15;

  // Convert double to Duration
  // int hours = decimalNumber.floor();

  // int minutes = ((decimalNumber * 100) % 100).floor();

  // if (minutes >= 60) {
  //   hours++;
  //   minutes = 0;
  // }

  Duration duration = Duration(seconds: seconds);

  return duration;
}

String formatOpportunityCount(int count) {
  if (count < 10) {
    return count.toString();
  } else if (count < 100) {
    return '${(count ~/ 10) * 10}+';
  } else if (count < 1000) {
    return '${(count ~/ 100) * 100}+';
  } else if (count < 10000) {
    return '${(count ~/ 1000) * 1000}+';
  } else if (count < 100000) {
    return '${(count ~/ 10000) * 10000}+';
  } else {
    return '100000+';
  }
}

String formatReviewsCount(int reviewsCount) {
  if (reviewsCount < 1000) {
    return reviewsCount.toString();
  } else if (reviewsCount < 1000000) {
    double countInK = reviewsCount / 1000;
    return '${countInK.round()}K';
  } else {
    double countInM = reviewsCount / 1000000;
    return '${countInM.round()}M';
  }
}

int parseHours(dynamic data) {
  // var newData = data.re jsonEncode(data);
  int hours = 0;

  if (data.runtimeType == int) {
    hours = data;
  } else if (data.runtimeType == double) {
    hours = data.toInt();
  } else if (data.runtimeType == String) {
    try {
      hours = double.parse(data).toInt();
      // hours = hours.toInt();
    } catch (e) {
      try {
        hours = int.parse(data);
        // hours = hours.toInt();
      } catch (e) {
        hours = 0; // Default value or any other appropriate handling.
      }
      hours = 0; // Default value or any other appropriate handling.
    }
  } else {
    hours = 0; // Default value or any other appropriate handling.
  }

  return hours;
}
