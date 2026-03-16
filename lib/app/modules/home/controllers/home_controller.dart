import 'package:get/get.dart';

class HomeController extends GetxController {
  //TODO: Implement HomeController

  final count = 0.obs;
  List<String> imgList = [
    "assets/Screenshot 2025-03-27 221716.png",
    "assets/Screenshot 2025-03-29 201119.png",
    "assets/Screenshot 2025-03-29 201211.png"
  ];

  void increment() => count.value++;
}
