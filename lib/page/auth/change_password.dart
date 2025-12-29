import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/controller/auth.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_field.dart';
import 'package:traveler/widgets/txt_widget.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({Key? key}) : super(key: key);

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  @override
  void initState() {
    email.text = currentUser.email;
    super.initState();
  }

  TextEditingController email = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          color: Colors.white,
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Image.asset(
            "assets/icons/forgot.png",
            fit: BoxFit.fill,
            // height: Get.height,
            // width: Get.width,
          ),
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
                                  SizedBox(height: 1.h),
                                  Row(
                                    children: [
                                      onPress(
                                          ontap: () {
                                            Get.back();
                                          },
                                          child: Image.asset(
                                            "assets/icons/back.png",
                                            height: 2.h,
                                          )),
                                      Spacer(),
                                      text_widget(
                                        "Change Password".tr,
                                        fontSize: 18.sp,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 5.h),
                                  text_widget(
                                      "Please type in your email to change your\npassword".tr,
                                      fontSize: 13.4.sp,
                                      fontWeight: FontWeight.w400),
                                  SizedBox(height: 5.h),
                                  textFieldWithPrefixSuffuxIconAndHintText(
                                    "Enter your email address".tr,
                                    controller: email,
                                    fillColor: Colors.white,
                                    mainTxtColor: Colors.black,
                                    obsecure: false,
                                    radius: 40,
                                    hintColor: Color(0xff1E1E1E),
                                    isPrefix: true,
                                    prefixIcon: "assets/icons/mail.png",
                                    bColor: Color(0xffDFDFDF),
                                  ),
                                  SizedBox(height: 2.h),
                                  SizedBox(height: 6.h),
                                  gradientButton("Send".tr,
                                      font: 16,
                                      txtColor: MyColors.white, ontap: () {
                                    _.forgetPassword(email.text);
                                  },
                                      isGrediant: false,
                                      width: 90,
                                      radius: BorderRadius.circular(40),
                                      height: 6,
                                      isColor: true,
                                      clr: MyColors.primary),
                                  SizedBox(height: 3.h),
                                ],
                              ),
                            ),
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
