// import 'package:device_info_plus/device_info_plus.dart';
import 'package:get_storage/get_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';

class Utils {
  static GetStorage getStorage = GetStorage();
  static PackageInfo? packageInfo;
  // static AndroidDeviceInfo? androidInfo;
  // static IosDeviceInfo? iosInfo;
  static DateTime? servertime;
  static bool isTestMode = false;


  static final header = {
  'Accept': '*/*',
  'Accept-Language': 'en-IN,en;q=0.9,hi-IN;q=0.8,hi;q=0.7,en-US;q=0.6,en-GB;q=0.5',
  'Connection': 'keep-alive',
  'Content-Type': 'application/json',
  'Origin': 'http://localhost:3000',
  'Referer': 'http://localhost:3000/',
  'Sec-Fetch-Dest': 'empty',
  'Sec-Fetch-Mode': 'cors',
  'Sec-Fetch-Site': 'cross-site',
  'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36',
  'sec-ch-ua': '"Google Chrome";v="141", "Not?A_Brand";v="8", "Chromium";v="141"',
  'sec-ch-ua-mobile': '?0',
  'sec-ch-ua-platform': '"Windows"'
  };

  static String baseUrl = "https://api-dev.billdot.co.in/";
  static String otpEndUrl = "api/auth/send-otp";
  static String verifyOtpEndUrl = "api/auth/verify-otp";
  static String loginEndUrl = "api/auth/login";
  static String forgotEndUrl = "api/auth/reset-password";
  static String registerEndUrl = "api/auth/register";
}
