import 'dart:developer';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/page/auth/login_page.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_widget.dart';

class BoardingScreen extends StatefulWidget {
  const BoardingScreen({Key? key}) : super(key: key);

  @override
  State<BoardingScreen> createState() => _BoardingScreenState();
}

class _BoardingScreenState extends State<BoardingScreen> {
  List txts = [
    "Find like-minded People near you".tr,
    "Catch Up with other Travelers and Families".tr,
    "Chat with other Travelers around the World".tr,
    "Discuss important topics in specific Groups".tr,
    "A View into the Future".tr,
  ];
  List txt1 = [
    "Explore the Map and meet with new people and families around you. Filter for age, language, interests, travel-type and more."
        .tr,
    "Find new play-buddies for your kids by searching for a specific age.".tr,
    "Plan your next trip or adventure together or just discuss the latest news."
        .tr,
    "Ask for advice and stay informed in designated public groups for specific topics. Or even create your own group for you and your friends."
        .tr,
    "See where other travelers will be in 1 week, 2 weeks or even a month and plan to catch up"
        .tr,
  ];
  int selectPage = 0;
  PageController controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: Colors.white,
        ),
        Positioned.fill(
            child: AnimatedSwitcher(
                duration: Duration(milliseconds: 500),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: Image.asset(
                    selectPage == 0
                        ? "assets/icons/bo1.png"
                        : selectPage == 1
                            ? "assets/icons/bo2.png"
                            : selectPage == 2
                                ? "assets/icons/bo3.png"
                                : selectPage == 3
                                    ? "assets/icons/bo4.png"
                                    : "assets/icons/bo5.png",
                    key: ValueKey<int>(selectPage), // Unique key for each page
                    fit: BoxFit.cover,
                    height: Get.height,
                    width: Get.width))),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            top: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacer(),
                Center(
                  child: SizedBox(
                      height: 17.h,
                      width: 83.w,
                      child: Center(
                          child: PageView.builder(
                              controller: controller,
                              onPageChanged: (value) {
                                selectPage = value;
                                setState(() {});
                              },
                              // physics: const NeverScrollableScrollPhysics(),
                              itemCount: txts.length,
                              itemBuilder: (context, index) {
                                return Column(children: [
                                  text_widget(txts[index],
                                      color: Colors.white,
                                      fontSize: 19.sp,
                                      fontWeight: FontWeight.bold,
                                      textAlign: TextAlign.center),
                                  SizedBox(height: 1.h),
                                  text_widget(txt1[index],
                                      fontSize: 14.5.sp,
                                      color: Colors.white,
                                      textAlign: TextAlign.center)
                                ]);
                              }))),
                ),
                SizedBox(height: 1.h),
                Center(
                  child: SmoothPageIndicator(
                    controller: controller,
                    count: 5,
                    axisDirection: Axis.horizontal,
                    effect: WormEffect(
                        dotColor: Colors.white.withOpacity(0.3),
                        activeDotColor: MyColors.white,
                        dotHeight: 1.h,
                        dotWidth: 1.h),
                  ),
                ),
                SizedBox(height: 3.h),
                Center(
                    child: SizedBox(
                        width: 80.w,
                        child: Row(children: [
                          selectPage == 4
                              ? text_widget(
                                  "Skip".tr,
                                  color: Colors.transparent,
                                  decoration: TextDecoration.underline,
                                  fontSize: 15.sp,
                                )
                              : onPress(
                                  ontap: () {
                                    Get.to(LoginPage());
                                  },
                                  child: text_widget(
                                    "Skip".tr,
                                    color: Colors.white,
                                    decoration: TextDecoration.underline,
                                    fontSize: 15.sp,
                                  ),
                                ),
                          Spacer(),
                          onPress(
                              ontap: () {
                                if (selectPage == 0) {
                                  null;
                                } else {
                                  setState(() {
                                    selectPage--;
                                  });
                                  controller.animateToPage(selectPage,
                                      duration:
                                          const Duration(microseconds: 300),
                                      curve: Curves.linear);
                                  // log(selectPage.toString());
                                }
                              },
                              child: Transform(
                                alignment: Alignment.center,
                                transform:
                                    Matrix4.rotationY(pi), // Flip horizontally
                                child: Image.asset("assets/icons/arr.png",
                                    height: 5.h),
                              )),
                          SizedBox(width: 2.w),
                          onPress(
                            ontap: () {
                              if (selectPage == 4) {
                                Get.to(const LoginPage());
                              } else {
                                setState(() {
                                  selectPage++;
                                });
                                controller.animateToPage(selectPage,
                                    duration: const Duration(microseconds: 300),
                                    curve: Curves.linear);
                                // log(selectPage.toString());
                              }
                            },
                            child: Image.asset("assets/icons/arr.png",
                                height: 5.h),
                          ),
                          Spacer(),
                          onPress(
                              ontap: () {},
                              child: text_widget("Skip".tr,
                                  color: Colors.transparent,
                                  decoration: TextDecoration.underline,
                                  fontSize: 15.sp))
                        ])))
              ],
            ),
          ),
        ),
        Positioned(
            child: Container(
          color: Color(0xffF5F5F5),
          height: 20.h,
          width: 100.w,
          child: Center(
            child: Image.asset(
              'assets/icons/Dark.png',
              height: 7.h,
            ),
          ),
        ))
      ],
    );
  }
}
