import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/controller/auth.dart';
import 'package:traveler/page/auth/login_page.dart';
import 'package:traveler/page/auth/profile_detail.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/language_pop.dart';
import 'package:traveler/widgets/txt_field.dart';
import 'package:traveler/widgets/txt_widget.dart';

class SingupPage extends StatefulWidget {
  const SingupPage({Key? key}) : super(key: key);

  @override
  State<SingupPage> createState() => _SingupPageState();
}

class _SingupPageState extends State<SingupPage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: Colors.white,
        ),
        Scaffold(
            backgroundColor: Colors.transparent,
            body: GetBuilder<AuthController>(
              init: AuthController(),
              builder: (AuthController _) => Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SafeArea(
                            bottom: false,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 22.0),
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
                                    child: Image.asset(
                                      "assets/icons/Dark.png",
                                      height: 4.4.h,
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                  textFieldWithPrefixSuffuxIconAndHintText(
                                    "Enter your email address".tr,
                                    controller: _.email,
                                    fillColor: Colors.white,
                                    mainTxtColor: Colors.black,
                                    obsecure: false,
                                    radius: 40,
                                    hintColor: const Color(0xff1E1E1E),
                                    isPrefix: true,
                                    prefixIcon: "assets/icons/mail.png",
                                    bColor: const Color(0xffDFDFDF),
                                  ),
                                  SizedBox(height: 2.h),
                                  textFieldWithPrefixSuffuxIconAndHintText(
                                    "Enter Your Password".tr,
                                    controller: _.password,
                                    fillColor: Colors.white,
                                    mainTxtColor: Colors.black,
                                    obsecure: true,
                                    radius: 40,
                                    hintColor: const Color(0xff1E1E1E),
                                    isPrefix: true,
                                    prefixIcon: "assets/icons/lock.png",
                                    bColor: const Color(0xffDFDFDF),
                                  ),
                                  SizedBox(height: 2.h),
                                  textFieldWithPrefixSuffuxIconAndHintText(
                                    "Confirm Password".tr,
                                    controller: _.confirmPassword,
                                    fillColor: Colors.white,
                                    mainTxtColor: Colors.black,
                                    obsecure: true,
                                    radius: 40,
                                    hintColor: const Color(0xff1E1E1E),
                                    isPrefix: true,
                                    prefixIcon: "assets/icons/lock.png",
                                    bColor: const Color(0xffDFDFDF),
                                  ),
                                  SizedBox(height: 6.h),
                                  gradientButton("Sign Up".tr,
                                      font: 16, txtColor: MyColors.white,
                                      ontap: () async {
                                    await _.registerUserOO0();
                                  },
                                      isGrediant: false,
                                      width: 90,
                                      radius: BorderRadius.circular(40),
                                      height: 6,
                                      isColor: true,
                                      clr: MyColors.primary),
                                  SizedBox(height: 3.h),
                                  Center(
                                    child: text_widget(
                                      "OR".tr,
                                      color: Colors.black,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                  SizedBox(height: 3.h),
                                  Image.asset("assets/icons/apple.png"),
                                  SizedBox(height: 2.h),
                                  Image.asset("assets/icons/fb.png"),
                                  SizedBox(height: 2.h),
                                  InkWell(
                                      onTap: () {
                                        _.gmailLogin(context);
                                      },
                                      child:
                                          Image.asset("assets/icons/gog.png")),
                                  SizedBox(height: 5.h),
                                  Center(
                                    child: InkWell(
                                      onTap: () {
                                        Get.to(const LoginPage());
                                      },
                                      child: RichText(
                                        text: TextSpan(
                                          style: GoogleFonts.plusJakartaSans(
                                            color: Colors.black,
                                            fontSize: 14.5.sp,
                                          ),
                                          children: <TextSpan>[
                                            TextSpan(
                                                text:
                                                    "${"Already have an account?".tr}\t "),
                                            TextSpan(
                                              text: 'Login'.tr,
                                              style:
                                                  GoogleFonts.plusJakartaSans(
                                                color: MyColors.black,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14.5.sp,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 2.h),
                                ],
                              ),
                            ),
                          ),
                          Image.asset(
                            "assets/icons/login.png",
                            fit: BoxFit.fill,
                            // height: Get.height,
                            // width: Get.width,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }
}
