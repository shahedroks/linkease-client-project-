import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_widget.dart';

class EnableLocation extends StatefulWidget {
  const EnableLocation({Key? key}) : super(key: key);

  @override
  State<EnableLocation> createState() => _EnableLocationState();
}

class _EnableLocationState extends State<EnableLocation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
            bottom: false,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 33.0, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 0.5.h),
                  Row(
                    children: [
                      Image.asset(
                        "assets/icons/back.png",
                        height: 2.h,
                      ),
                      const Spacer(),
                      Image.asset(
                        "assets/icons/Dark.png",
                        height: 4.2.h,
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Center(
                      child: Image.asset("assets/icons/pin.png", height: 22.h)),
                  SizedBox(height: 4.h),
                  text_widget(
                    "Enable Location Access To Help You Find Local Connections",
                    fontWeight: FontWeight.w600,
                    fontSize: 18.sp,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 2.h),
                  Center(
                    child: text_widget(
                      "You can allow automatic location sharing",
                      fontSize: 14.sp,
                      color: const Color(0xff868686),
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Center(
                    child: text_widget(
                      "OR",
                      fontSize: 14.sp,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Center(
                    child: text_widget(
                      "Manually set your location within the app at any time",
                      fontSize: 14.sp,
                      color: const Color(0xff868686),
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Image.asset("assets/icons/privacy.png"),
                  SizedBox(height: 5.h),
                  gradientButton("Use My Location".tr,
                      font: 15, txtColor: MyColors.white, ontap: () {
                    Get.offAll(const HomeDrawer());
                  },
                      isGrediant: false,
                      width: 90,
                      radius: BorderRadius.circular(40),
                      height: 5.5,
                      isColor: true,
                      clr: MyColors.primary),
                  SizedBox(height: 1.h),
                  Center(
                    child: onPress(
                      ontap: () {
                        Get.offAll(const HomeDrawer());
                      },
                      child: text_widget(
                        "I set my location manually",
                        fontSize: 13.5.sp,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ),
    );
  }
}
