import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/page/auth/travel_style.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/language_pop.dart';
import 'package:traveler/widgets/txt_widget.dart';

class ChooseInterest extends StatefulWidget {
  const ChooseInterest({Key? key}) : super(key: key);

  @override
  State<ChooseInterest> createState() => _ChooseInterestState();
}

class _ChooseInterestState extends State<ChooseInterest> {
  List txt = [
    "Sailor",
    "Backpacker",
    "Traveling Family",
    // "Solo-Traveler",
    "Camper",
    "Digital Nomad",
    // "Traveling couple",
  ];

  List<bool> selectedList = List.generate(7, (index) => false);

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
                              SizedBox(height: 4.h),
                              text_widget(
                                "Travel Style".tr,
                                fontSize: 18.6.sp,
                                fontWeight: FontWeight.bold,
                                color: MyColors.primary1,
                              ),
                              SizedBox(height: 0.4.h),
                              text_widget("What kind of traveler are you?".tr,
                                  fontSize: 16.sp, fontWeight: FontWeight.w600),
                              SizedBox(height: 2.h),
                              Wrap(
                                children: List.generate(txt.length, (index) {
                                  bool isSelected = selectedList[
                                      index]; // Get the current selection state of each chip

                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: FilterChip(
                                      checkmarkColor: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                      label: text_widget(
                                        txt[index],
                                        fontSize: 16.sp,
                                        fontWeight: isSelected
                                            ? FontWeight.w500
                                            : FontWeight.w400,
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 10),
                                      onSelected: (value) {
                                        setState(() {
                                          // Toggle the selection
                                          selectedList[index] =
                                              !selectedList[index];

                                          if (selectedList[index]) {
                                            // If selected, check the limit
                                            if (currentUser
                                                    .travelerKinds.length <
                                                4) {
                                              currentUser.travelerKinds
                                                  .add(txt[index]);
                                            } else {
                                              // Revert the toggle if the limit is reached
                                              selectedList[index] = false;
                                            }
                                          } else {
                                            // If unselected, remove from the list
                                            currentUser.travelerKinds
                                                .remove(txt[index]);
                                          }
                                        });

                                        print(
                                            "Selected Traveler Kinds: ${currentUser.travelerKinds}");
                                      },
                                      selectedColor: MyColors.primary,
                                      backgroundColor: Colors.white,
                                      // Default image when not selected
                                      selected: isSelected,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(40),
                                        side: const BorderSide(
                                          color: Color(0xffE6E6E6),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              SizedBox(height: 4.h),
                              gradientButton("Next".tr,
                                  font: 16,
                                  txtColor: MyColors.white, ontap: () async {
                                if (currentUser.travelerKinds.isEmpty) {
                                  EasyLoading.showInfo(
                                      'Select at least 1 kind');
                                } else {
                                  await Get.find<FirestoreServices>()
                                      .updateUser(currentUser);
                                  Get.to(const TravelStyle());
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
