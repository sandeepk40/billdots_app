import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';

class CartlistController extends GetxController {
  //TODO: Implement CartlistController

  final count = 0.obs;
  InAppWebViewController? webViewController;

  void increment() => count.value++;
}
