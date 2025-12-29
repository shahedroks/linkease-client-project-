import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/page/home/screens/bottom_nav.dart';
import 'package:traveler/page/home/screens/enable_location.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_widget.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({Key? key}) : super(key: key);

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  int current = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 33.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2.h),
                Row(
                  children: [
                    onPress(
                        ontap: () {
                          Get.find<MyDrawerController>().active = 0;
                          Get.find<MyDrawerController>().update();
                          Get.find<NavControllerT>().selectedIndex = 0;
                          Get.find<NavControllerT>().update();

                          Get.back();
                        },
                        child: Image.asset(
                          "assets/icons/back.png",
                          height: 2.h,
                        )),
                    const Spacer(),
                    Center(
                      child: Image.asset(
                        "assets/icons/Dark.png",
                        height: 4.4.h,
                      ),
                    ),
                    const Spacer(),
                    Image.asset(
                      "assets/icons/back.png",
                      height: 2.h,
                      color: Colors.transparent,
                    )
                  ],
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    const Spacer(),
                    text_widget("Try",
                        fontSize: 18.5.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                    text_widget(" Premium ",
                        fontSize: 18.5.sp,
                        fontWeight: FontWeight.w500,
                        color: MyColors.primary),
                    text_widget("For Free!",
                        fontSize: 18.5.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                    const Spacer(),
                  ],
                ),
                Center(
                  child: text_widget("Get Unlimited Access",
                      fontSize: 18.5.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
                SizedBox(height: 2.h),
                SizedBox(height: 4.h),
                Center(
                  child: text_widget(
                    "Early Bird",
                    color: MyColors.primary,
                    decorationColor: MyColors.primary,
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.center,
                    fontSize: 16.2.sp,
                  ),
                ),
                SizedBox(height: 2.h),
                Center(
                  child: text_widget(
                    "You are enjoying all features for free. Thank you for joining and supporting LinkEase",
                    color: MyColors.primary,
                    decorationColor: MyColors.primary,
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.center,
                    fontSize: 16.2.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Center(
                  child: Image.asset(
                    "assets/images/thank-you.gif",
                    height: 30.h,
                  ),
                ),
                const Spacer(),
                gradientButton("Go Free".tr, font: 16, txtColor: MyColors.white,
                    ontap: () {
                  Get.to(const EnableLocation());
                },
                    isGrediant: false,
                    width: 90,
                    radius: BorderRadius.circular(40),
                    height: 6,
                    isColor: true,
                    clr: MyColors.primary),
                SizedBox(height: 4.h),
              ],
            ),
          )),
    );
  }
}
