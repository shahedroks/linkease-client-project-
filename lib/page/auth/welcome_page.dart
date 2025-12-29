import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/page/auth/boarind_Screen.dart';
import 'package:traveler/page/auth/login_page.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/txt_widget.dart';
import 'package:typewritertext/typewritertext.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({Key? key}) : super(key: key);

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            "assets/icons/welll.png",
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
                  Center(
                      child: Image.asset(
                    "assets/icons/Dark.png",
                    height: 7.h,
                  )),
                  SizedBox(height: 2.h),
                  //           Row(
                  //             children: [
                  //               Spacer(),

                  // text_widget('Connect with other',

                  //   fontSize: 20.sp,
                  //   color: MyColors.primary1,
                  //   fontWeight: FontWeight.bold,
                  // ),

                  //               Spacer(),
                  //             ],
                  //           ),
                  SizedBox(height: 2.h),
                  // Row(
                  //   children: [
                  //     const Spacer(),
                  //     SizedBox(
                  //       // width: 250.0,
                  //       child: DefaultTextStyle(
                  //         style: GoogleFonts.lato(
                  //           fontSize: 17.sp,
                  //           color: Colors.black,
                  //           fontWeight: FontWeight.bold,
                  //         ),
                  //         child: AnimatedTextKit(
                  //           repeatForever: true,
                  //           animatedTexts: [
                  //             TypewriterAnimatedText(
                  //               'Campers',
                  //               speed: const Duration(milliseconds: 100),
                  //               textStyle: GoogleFonts.lato(
                  //                 fontSize: 17.sp,
                  //                 color: Colors.black,
                  //                 fontWeight: FontWeight.bold,
                  //               ),
                  //             ),
                  //             TypewriterAnimatedText(
                  //               'Solo-Travelers',
                  //               speed: const Duration(milliseconds: 100),
                  //               textStyle: GoogleFonts.lato(
                  //                 fontSize: 17.sp,
                  //                 color: Colors.black,
                  //                 fontWeight: FontWeight.bold,
                  //               ),
                  //             ),
                  //             TypewriterAnimatedText(
                  //               'Traveling families',
                  //               speed: const Duration(milliseconds: 100),
                  //               textStyle: GoogleFonts.lato(
                  //                 fontSize: 17.sp,
                  //                 color: Colors.black,
                  //                 fontWeight: FontWeight.bold,
                  //               ),
                  //             ),
                  //             TypewriterAnimatedText(
                  //               'Backpackers',
                  //               speed: const Duration(milliseconds: 100),
                  //               textStyle: GoogleFonts.lato(
                  //                 fontSize: 17.sp,
                  //                 color: Colors.black,
                  //                 fontWeight: FontWeight.bold,
                  //               ),
                  //             ),
                  //             TypewriterAnimatedText(
                  //               'Sallors',
                  //               speed: const Duration(milliseconds: 100),
                  //               textStyle: GoogleFonts.lato(
                  //                 fontSize: 17.sp,
                  //                 color: Colors.black,
                  //                 fontWeight: FontWeight.bold,
                  //               ),
                  //             ),
                  //             TypewriterAnimatedText(
                  //               'Digital Nomads',
                  //               speed: const Duration(milliseconds: 100),
                  //               textStyle: GoogleFonts.lato(
                  //                 fontSize: 17.sp,
                  //                 color: Colors.black,
                  //                 fontWeight: FontWeight.bold,
                  //               ),
                  //             ),
                  //             TypewriterAnimatedText(
                  //               'Campers',
                  //               speed: const Duration(milliseconds: 100),
                  //               textStyle: GoogleFonts.lato(
                  //                 fontSize: 17.sp,
                  //                 color: Colors.black,
                  //                 fontWeight: FontWeight.bold,
                  //               ),
                  //             ),
                  //           ],
                  //           onTap: () {
                  //             print("Tap Event");
                  //           },
                  //         ),
                  //       ),
                  //     ),
                  //     const Spacer(),
                  //   ],
                  // ),

                  const Spacer(),
                  text_widget(
                    "Find-Like Minded Families \nand Kids for a Meetup".tr,
                    fontSize: 19.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(height: 1.h),
                  text_widget(
                    "Connect with other families around the globe and start exploring the world together!"
                        .tr,
                    fontSize: 15.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
                  SizedBox(height: 5.h),
                  gradientButton("Get Started".tr,
                      font: 16, txtColor: MyColors.primary, ontap: () {
                    Get.to(const BoardingScreen());
                    // userType==1?
                    // Get.offAll(BottomNavEmployee()):Get.offAll(BottomNavHR());
                    // userType==1?
                    // Get.offAll(HomeDrawer()):Get.offAll(WrapDrawer());
                  },
                      isGrediant: false,
                      width: 90,
                      radius: BorderRadius.circular(40),
                      height: 6,
                      isColor: true,
                      clr: MyColors.white),
                  SizedBox(height: 3.h),
                  Center(
                    child: InkWell(
                      onTap: () {
                        Get.to(const LoginPage());
                      },
                      child: RichText(
                        text: TextSpan(
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.white,
                            fontSize: 14.5.sp,
                          ),
                          children: <TextSpan>[
                            TextSpan(
                                text: "${"Already have an account?".tr}\t "),
                            TextSpan(
                              text: 'Login'.tr,
                              style: GoogleFonts.plusJakartaSans(
                                color: MyColors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14.5.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
