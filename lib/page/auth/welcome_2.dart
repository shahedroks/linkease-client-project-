import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/page/auth/choose_interest.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/language_pop.dart';
import 'package:traveler/widgets/txt_widget.dart';

class WelcomePage2 extends StatefulWidget {
  const WelcomePage2({Key? key}) : super(key: key);

  @override
  State<WelcomePage2> createState() => _WelcomePage2State();
}

class _WelcomePage2State extends State<WelcomePage2> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            "assets/icons/wel2.png",
            fit: BoxFit.cover,
            height: Get.height,
            width: Get.width,
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Spacer(),
                      LanguageDropdown(),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child:
                          Image.asset("assets/icons/Light.png", height: 8.4.h),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  text_widget(
                    "Let‘s get to know you better Help us personalize your experience. ",
                    fontSize: 19.sp,
                    color: Colors.white,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 4.h),
                  Center(
                    child: text_widget(
                      " This will only take a couple of minutes.",
                      fontSize: 16.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  gradientButton("Start".tr,
                      font: 16, txtColor: MyColors.primary, ontap: () {
                    Get.to(const ChooseInterest());
                  },
                      isGrediant: false,
                      width: 90,
                      radius: BorderRadius.circular(40),
                      height: 6,
                      isColor: true,
                      clr: MyColors.white),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
