import 'package:billdot/app/modules/profile/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

import '../controllers/bottombar_controller.dart';

class BottombarView extends GetView<BottombarController> {
  const BottombarView({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(BottombarController());
    Get.put(ProfileController());
    return GetBuilder<BottombarController>(
      builder: (controller) {
        return SafeArea(
          bottom: true,
          top: false,
          left: false,
          right: false,
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            backgroundColor: Colors.black,
            body: PersistentTabView(
              margin: EdgeInsets.only(left: 16, right: 16, bottom: 15),
              context,
              handleAndroidBackButtonPress: true,
              backgroundColor: Colors.red,
              navBarHeight: 55,
              decoration: NavBarDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  stops: [0.25, 1],
                  colors: [
                    Color(0xFF0D9EA8),
                    Color(0xFF74D45E),

                    // Bluish green shade
                  ],
                ),
                borderRadius: BorderRadius.all(
                  Radius.circular(50),
                ),
                colorBehindNavBar: Colors.transparent,
              ),
              screens: controller.buildScreens(),
              controller: controller.persistentController,
              items: controller.items(context),
              navBarStyle: NavBarStyle.style1,
              stateManagement: false,
              resizeToAvoidBottomInset: true,
              // bottomScreenMargin: 10.h,
              onItemSelected: (value) {
                // controller.onItemTapped(value);
              },
            ),
          ),
        );
      },
    );
  }
}
