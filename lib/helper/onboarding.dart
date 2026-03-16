import 'package:billdot/common_widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../common_widgets/common_text.dart';
import '../core/them/const_color.dart';
import 'onboarding_screen_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  bool isLastPage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ConstColor.appBackgroundColor,
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  isLastPage = index == 3;
                });
              },
              children: [
                OnboardingScreenWidget(
                    header: 'Welcome to Scaniva',
                    description:
                        'Shop Faster, Smarter, & Without waiting in long billing queues.',
                    imageUrl: 'assets/sceen1.png'),
                OnboardingScreenWidget(
                    header: 'Scan Products Instantly',
                    description:
                        'Scan items using your phone, add to cart, and track your shopping in real time.',
                    imageUrl: 'assets/screen2.png'),
                OnboardingScreenWidget(
                    header: 'No Balance? No Worries',
                    description:
                        'Get instant short-term credit and complete your shopping stress-free.',
                    imageUrl: 'assets/screen3.png'),
                OnboardingScreenWidget(
                    header: "Let's Get Started",
                    description: 'Your smarter retail journey begins now',
                    imageUrl: 'assets/screen4.png'),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: isLastPage
                ? Column(
                  children: [
                    CustomButton(onBtnPress: (){
                      Get.offNamed("/authentication");
                    },
                      buttonText: "Get Started",
                      textColor: ConstColor.whiteColor,
                      borderRadius: 10,
                      height: 20,
                      padding: EdgeInsets.only(left: 20,right: 20,top: 5,bottom: 5),
                    ),
                  ],
                )
                : Column(
                  children: [
                    Center(
                        child: SmoothPageIndicator(
                        onDotClicked: (index) {
                          _controller.animateToPage(index,
                              duration: Duration(milliseconds: 500),
                              curve: Curves.easeInOut);
                        },
                        controller: _controller,
                        count: 4,
                        effect: WormEffect(
                            spacing: 5,
                            dotColor: ConstColor.whiteColor,
                            activeDotColor: ConstColor.yellowColor),
                      )),
                    SizedBox(height: 17,),
                    CustomButton(onBtnPress: (){
                      _controller.nextPage(
                                  duration: Duration(milliseconds: 500),
                                  curve: Curves.easeInOut);
                    },
                        buttonText: "Next",
                      textColor: ConstColor.boldBlackColor,
                      height: 20,
                      padding: EdgeInsets.only(left: 20,right: 20,top: 5,bottom: 5),
                      backgroundColor: ConstColor.yellowColor,

                    ),
                    Spacer(),
                    // SizedBox(height: 47,),

                    // TextButton(
                    //     onPressed: () {
                    //       _controller.nextPage(
                    //           duration: Duration(milliseconds: 500),
                    //           curve: Curves.easeInOut);
                    //       // _controller.nextPage(durtion: Duration(milliseconds: 500));
                    //     },
                    //     child: Text("NEXT",
                    //         style: TextStyle(
                    //             color: ConstColor.yellowColor, fontSize: 18))),
                  ],
                ),
          ),
        ],
      ),
    );
  }
}
