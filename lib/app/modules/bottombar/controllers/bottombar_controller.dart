import 'package:billdot/app/modules/home/views/home_view.dart';
import 'package:billdot/app/modules/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class BottombarController extends GetxController {
  PersistentTabController? persistentController;

  @override
  void onInit() {
    super.onInit();
    persistentController = PersistentTabController(initialIndex: 0);
    persistentController?.addListener(() {});
  }

  List<Widget> buildScreens() {
    return [
      HomeView(),
      Container(),
      Container(),
      ProfileScreen(),
    ];
  }

  List<PersistentBottomNavBarItem> items(BuildContext? ctx) {
    return [
      PersistentBottomNavBarItem(
          icon: Icon(Icons.dashboard),
          inactiveIcon: Icon(Icons.dashboard),
          activeColorPrimary: Colors.white,
          textStyle: TextStyle(fontSize: 18.sp, color: Colors.white),
          title: "Dashboard"),
      PersistentBottomNavBarItem(
          icon: Icon(Icons.bar_chart),
          inactiveIcon: Icon(Icons.bar_chart),
          activeColorPrimary: Colors.white,
          textStyle: TextStyle(fontSize: 14.sp, color: Colors.white),
          title: "List"),
      PersistentBottomNavBarItem(
          icon: Icon(FontAwesomeIcons.wallet),
          inactiveIcon: Icon(FontAwesomeIcons.wallet),
          activeColorPrimary: Colors.white,
          textStyle: TextStyle(fontSize: 14.sp, color: Colors.white),
          title: "Booking"),
      PersistentBottomNavBarItem(
          icon: Icon(Icons.person),
          inactiveIcon: Icon(Icons.person),
          activeColorPrimary: Colors.white,
          textStyle: TextStyle(fontSize: 14.sp, color: Colors.white),
          title: "Profile"),
    ];
  }
}
