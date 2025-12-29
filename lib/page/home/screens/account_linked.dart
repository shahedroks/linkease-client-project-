import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_field.dart';
import 'package:traveler/widgets/txt_widget.dart';

class AccountLinked extends StatefulWidget {
  const AccountLinked({Key? key}) : super(key: key);

  @override
  State<AccountLinked> createState() => _AccountLinkedState();
}

class _AccountLinkedState extends State<AccountLinked> {
  TextEditingController insta = TextEditingController();
  TextEditingController fb = TextEditingController();
  TextEditingController x = TextEditingController();

  @override
  void initState() {
    if (currentUser.fb.isNotEmpty) {
      fb.text = currentUser.fb;
    }
    if (currentUser.x.isNotEmpty) {
      x.text = currentUser.x;
    }
    if (currentUser.insta.isNotEmpty) {
      insta.text = currentUser.insta;
    }
    super.initState();
  }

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
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SafeArea(
                        bottom: false,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 22.0),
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
                                    "Account Linked",
                                    fontSize: 18.sp,
                                  ),
                                ],
                              ),
                              SizedBox(height: 5.h),
                              textFieldWithPrefixSuffuxIconAndHintText(
                                "Enter your insta username".tr,
                                controller: insta,
                                fillColor: Colors.white,
                                mainTxtColor: Colors.black,
                                obsecure: false,
                                radius: 40,
                                hintColor: Color(0xff1E1E1E),
                                isPrefix: true,
                                prefixIcon: "assets/icons/link1.png",
                                bColor: Color(0xffDFDFDF),
                              ),
                              SizedBox(height: 2.h),
                              textFieldWithPrefixSuffuxIconAndHintText(
                                "Enter your fb username".tr,
                                controller: fb,
                                fillColor: Colors.white,
                                mainTxtColor: Colors.black,
                                obsecure: false,
                                radius: 40,
                                hintColor: Color(0xff1E1E1E),
                                isPrefix: true,
                                prefixIcon: "assets/icons/link2.png",
                                bColor: Color(0xffDFDFDF),
                              ),
                              SizedBox(height: 2.h),
                              textFieldWithPrefixSuffuxIconAndHintText(
                                "Enter your X username".tr,
                                controller: x,
                                fillColor: Colors.white,
                                mainTxtColor: Colors.black,
                                obsecure: false,
                                radius: 40,
                                hintColor: Color(0xff1E1E1E),
                                isPrefix: true,
                                prefixIcon: "assets/icons/link3.png",
                                bColor: Color(0xffDFDFDF),
                              ),
                              SizedBox(height: 2.h),
                              SizedBox(height: 6.h),
                              gradientButton("Save".tr,
                                  font: 16,
                                  txtColor: MyColors.white, ontap: () async {
                                if (fb.text.isNotEmpty) {
                                  currentUser.fb = fb.text;
                                }
                                if (x.text.isNotEmpty) {
                                  currentUser.x = fb.text;
                                }
                                if (insta.text.isNotEmpty) {
                                  currentUser.insta = insta.text;
                                }
                                if (fb.text.isNotEmpty ||
                                    x.text.isNotEmpty ||
                                    insta.text.isNotEmpty) {
                                  await Get.find<FirestoreServices>()
                                      .updateUser(currentUser);
                                  EasyLoading.showSuccess(
                                      'Updated Successfully');
                                }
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
        ),
      ],
    );
  }
}
