import 'dart:async';
import 'package:billdot/helper/shared_preferences_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import '../common_widgets/common_text.dart';
import '../common_widgets/custom_button.dart';
import '../core/them/const_color.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
final LocalAuthentication auth = LocalAuthentication();

class _SplashScreenState extends State<SplashScreen> {
  bool isShowRetry = false;

  @override
  void initState() {
    super.initState();
    _navigate();
  }

  void _checkBiometricAvailability()async{
    try {
      bool available = await auth.canCheckBiometrics;
      if(available) {
        _biometricAuthentication();
      }
    }catch(e){
      print(e.toString());
    }
  }

  Future<void> _biometricAuthentication() async {
    try{
      bool authentication = await auth.authenticate(localizedReason: "Need to be Verify Identity",
        biometricOnly: true,
      );
      if(authentication){
        Get.offNamed("/bottombar");
      }
    }catch(e){
      setState(() {
        isShowRetry= true;
      });
      print("error ${e.toString()}");
    }
  }

  void _navigate() {
    Future.delayed(Duration(seconds: 2),(){
      final String userName =  SharedPrefs.getString("DisplayName");
      if(userName != ""){
        final bool bioMetricEnable =  SharedPrefs.getBool("isBioMetricEnable");
        if(bioMetricEnable){
          _checkBiometricAvailability();
        }else {
          Get.offNamed("/bottombar");
        }
      }else{
        Get.offNamed("/onboarding");

      }
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: ConstColor.appBackgroundColor
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/applogo.png',
                height: 250.w,
                width: 250.w,
                fit: BoxFit.cover,
              ),

              Visibility(
                visible: isShowRetry,
                child: Column(
                  children: [
                    SizedBox(height: 70,),
                    CommonText(
                        text: 'You have canceled authentication',
                        fontSize: 16.w,
                        fontColor: ConstColor.whiteColor,
                        fontWeight: FontWeight.w600),
                    SizedBox(height: 40,),
                    CustomButton(
                      onBtnPress: () {
                        _biometricAuthentication();
                      },
                      buttonText: "Re-try Again",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w800,
                      borderRadius: 50,
                      textColor: ConstColor.boldBlackColor,
                      backgroundColor: ConstColor.yellowColor,
                    )
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
