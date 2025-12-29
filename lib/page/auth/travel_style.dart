import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/page/auth/add_photo.dart';
import 'package:traveler/page/home/screens/subscription_page.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/language_pop.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_field.dart';
import 'package:traveler/widgets/txt_widget.dart';

class TravelStyle extends StatefulWidget {
  const TravelStyle({Key? key}) : super(key: key);

  @override
  State<TravelStyle> createState() => _TravelStyleState();
}

class _TravelStyleState extends State<TravelStyle> {
  String? selectedValue1;
  int selectPage = 0;
  int childs = 0;

  PageController controller = PageController();
  List interestsList = [
    "Adventure (Hiking, Biking, Rafing",
    "Culture (Museums, Historical Sites)",
    "Relaxation (Beaches, Spas)",
    "Nature (National Parks, Wildlife)",
    "Food & Drink (Local Cuisine, Wine Tours)",
    "City Life (Shopping, Nightlife)",
    "Spiritual & Wellness (Retreats, Meditation)",
    "Family-Friendly Activities",
    "Sports (Skiing, Surfing, Golf)",
    "Technology & Innovation (Visiting Tech Hubs, Conferences)",
  ];
  List p3 = [
    "Hotels",
    "Hostels",
    "Luxury Resorts",
    "Camping/Outdoor",
    "Vacation Rentals (Airbnb, etc.)",
    "Couchsurfing",
    "Boutique Hotels",
    "Doesn't Matter / I'm Open to Anything",
  ];
  List p4 = [
    "Meet with other like-minded travelers",
    "Find travel partners",
    "Find buddies to play for my kids",
    // "Meet other singles (may be the love of my life)",
  ];
  List p5 = [
    "North America",
    "Europe",
    "Asia",
    "South America",
    "Africa",
    "Oceania",
    "Middle East",
    "Remote Destinations",
  ];
  List p6 = [
    "English",
    "German",
    "Spanish",
    "French",
    "Other",
  ];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Stack(
        children: [
          Container(
            color: Colors.white,
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 22.0),
                            child: Row(
                              children: [
                                onPress(
                                    ontap: () {
                                      if (selectPage == 0) {
                                        Get.back();
                                      } else {
                                        setState(() {
                                          selectPage--;
                                        });
                                        controller.animateToPage(selectPage,
                                            duration: const Duration(
                                                microseconds: 300),
                                            curve: Curves.linear);
                                      }
                                    },
                                    child: Image.asset(
                                      "assets/icons/back.png",
                                      height: 2.4.h,
                                    )),
                                const Spacer(),
                                const LanguageDropdown(),
                              ],
                            ),
                          ),
                          SizedBox(height: 1.h),
                          SizedBox(
                            height: Get.height,
                            child: PageView(
                              controller: controller,
                              onPageChanged: (value) {
                                setState(() {
                                  selectPage = value;
                                });
                              },
                              children: [
                                children(),
                                interests(),
                                accommodation(),
                                connections(),
                                regions(),
                                languages(),
                              ],
                            ),
                          ),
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
    );
  }

  FocusNode? focusNode;
  Widget children() {
    final List<TextEditingController> childAgeControllers = [];
    final List<DateTime?> dates = [];
    int childs = 0;
    String selectedValue1 = "Select";

    void updateChildControllers(BuildContext context, int count) {
      if (count > childAgeControllers.length) {
        for (int i = childAgeControllers.length; i < count; i++) {
          childAgeControllers.add(TextEditingController());
        }
      } else if (count < childAgeControllers.length) {
        for (int i = count; i < childAgeControllers.length; i++) {
          childAgeControllers[i].dispose();
        }
        childAgeControllers.removeRange(count, childAgeControllers.length);
      }
    }

    void updateChilddates(BuildContext context, int count) {
      if (count > dates.length) {
        for (int i = dates.length; i < count; i++) {
          dates.add(null);
        }
      } else if (count < dates.length) {
        dates.removeRange(count, dates.length);
      }
    }

    // DateTime? picked;
    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        return SingleChildScrollView(
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 6.h),
                      text_widget("Do you travel with children?".tr,
                          fontSize: 14.sp, fontWeight: FontWeight.w600),
                      SizedBox(height: 1.5.h),
                      customDropDown([
                        "No",
                        "Yes, 1 Child".tr,
                        "Yes, 2 Children".tr,
                        "Yes, 3 Children".tr,
                        "Yes, 4 Children".tr
                      ], "Select".tr, selectedValue1, (val) {
                        setState(() {
                          selectedValue1 = val ?? '';
                          childs = val == "No".tr
                              ? 0
                              : int.tryParse(
                                      RegExp(r'\d+').stringMatch(val ?? '') ??
                                          '0') ??
                                  0;
                          updateChildControllers(context, childs);
                          updateChilddates(context, childs);
                          currentUser.children = childs.toString();
                        });
                      }),
                      SizedBox(height: 2.h),

                      // Generate child age input fields
                      ...List.generate(childs, (index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 2.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              text_widget(
                                  "Please enter the age of the child".tr,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600),
                              SizedBox(height: 2.h),

                              // Option 1: Enter Age Directly
                              textFieldWithPrefixSuffuxIconAndHintText(
                                "Enter age in numbers i.e 5".tr,
                                fillColor: Colors.white,
                                controller: childAgeControllers[index],
                                isNumPad: true,
                                mainTxtColor: Colors.black,
                                obsecure: false,
                                radius: 40,
                                hintColor: const Color(0xff1E1E1E),
                                bColor: const Color(0xffDFDFDF),
                                onChanged: (val) {
                                  setState(() {
                                    if (val.isNotEmpty &&
                                        RegExp(r'^\d+$').hasMatch(val)) {
                                      childAgeControllers[index].text = val;
                                    }
                                  });
                                },
                              ),
                              SizedBox(height: 1.5.h),
                              Center(child: text_widget("OR", fontSize: 15.sp)),
                              // SizedBox(height: 1.5.h),

                              // Option 2: Enter Birth Year
                              // textFieldWithPrefixSuffuxIconAndHintText(
                              //   "Enter the year of birth".tr,
                              //   fillColor: Colors.white,
                              //   controller:
                              //       TextEditingController(), // Separate Controller
                              //   mainTxtColor: Colors.black,
                              //   obsecure: false,
                              //   radius: 40,
                              //   hintColor: Color(0xff1E1E1E),
                              //   bColor: Color(0xffDFDFDF),
                              //   isNumPad: true,
                              //   onChanged: (val) {
                              //     setState(() {
                              //       if (val.isNotEmpty &&
                              //           RegExp(r'^\d{4}$').hasMatch(val)) {
                              //         int birthYear = int.parse(val);
                              //         int currentYear = DateTime.now().year;
                              //         int age = currentYear - birthYear;
                              //         childAgeControllers[index].text =
                              //             age.toString();
                              //       }
                              //     });
                              //   },
                              // ),
                              // SizedBox(height: 1.5.h),
                              // Center(child: text_widget("OR", fontSize: 15.sp)),
                              SizedBox(height: 1.5.h),

                              // Option 3: Date Picker
                              InkWell(
                                onTap: () async {
                                  dates[index] = await showDatePicker(
                                    context: context,
                                    locale: const Locale("de", "DE"),
                                    initialDate: DateTime(2020),
                                    firstDate: DateTime(2015, 8),
                                    lastDate: DateTime.now(),
                                    builder:
                                        (BuildContext context, Widget? child) {
                                      return Theme(
                                        data: ThemeData.light().copyWith(
                                          primaryColor: const Color(
                                              0xFF02B5C1), // Primary color
                                          colorScheme: const ColorScheme.light(
                                            primary: Color(
                                                0xFF02B5C1), // Header background color
                                            onPrimary: Colors
                                                .white, // Header text color
                                            surface: Colors
                                                .white, // Background color
                                            onSurface:
                                                Colors.black, // Date text color
                                          ),
                                          dialogBackgroundColor: Colors
                                              .white, // Background color of the dialog
                                        ),
                                        child: child!,
                                      );
                                    },
                                  );

                                  if (dates[index] != null) {
                                    int currentYear = DateTime.now().year;
                                    int age = currentYear - dates[index]!.year;

                                    setState(() {
                                      childAgeControllers[index].text =
                                          age.toString();
                                    });
                                  }
                                },
                                child: textFieldWithPrefixSuffuxIconAndHintText(
                                  "Enter the exact date of birth".tr,
                                  fillColor: Colors.white,
                                  mainTxtColor: Colors.black,
                                  obsecure: false,
                                  controller: TextEditingController(
                                      text: dates[index] == null
                                          ? ""
                                          : DateFormat('dd/MMM/yyyy')
                                              .format(dates[index]!)),
                                  radius: 40,
                                  enable: false,
                                  isSuffix: true,
                                  suffixIcon: "assets/images/dob.png",
                                  hintColor: const Color(0xff1E1E1E),
                                  bColor: const Color(0xffDFDFDF),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      SizedBox(height: 6.h),

                      // Next Button
                      gradientButton("Next".tr,
                          font: 16, txtColor: MyColors.white, ontap: () async {
                        if (selectedValue1 == 'No') {
                          currentUser.childrens = [];

                          await Get.find<FirestoreServices>()
                              .updateUser(currentUser);

                          setState(() {
                            selectPage++;
                          });

                          controller.animateToPage(selectPage,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.linear);
                        } else {
                          List<int> childrenAges = [];

                          for (var controller in childAgeControllers) {
                            String input = controller.text.trim();
                            int? age;

                            if (RegExp(r'^\d{1,2}$').hasMatch(input)) {
                              // If input is directly an age (1-99)
                              age = int.tryParse(input);
                            }

                            if (age != null) {
                              childrenAges.add(age);
                            }
                          }

                          if (childrenAges.isEmpty) {
                            EasyLoading.showInfo('Age Missing'.tr);
                            return;
                          }

                          currentUser.childrens =
                              childrenAges.map((e) => e.toString()).toList();

                          await Get.find<FirestoreServices>()
                              .updateUser(currentUser);

                          setState(() {
                            selectPage++;
                          });

                          controller.animateToPage(selectPage,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.linear);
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
              ],
            ),
          ),
        );
      },
    );
  }

  Widget interests() {
    // currentUser.interests = [];
    // setState(() {});
    return SingleChildScrollView(
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      selectPage == 0
                          ? const SizedBox()
                          : Image.asset(
                              "assets/icons/back.png",
                              height: 2.4.h,
                              color: Colors.transparent,
                            ),
                      const Spacer(),
                      Center(
                        child: Image.asset(
                          "assets/icons/Dark.png",
                          height: 4.4.h,
                        ),
                      ),
                      const Spacer(),
                      selectPage == 0
                          ? const SizedBox()
                          : Image.asset(
                              "assets/icons/back.png",
                              height: 2.4.h,
                              color: Colors.transparent,
                            ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  text_widget(
                    "Travel Style".tr,
                    fontSize: 18.6.sp,
                    fontWeight: FontWeight.bold,
                    color: MyColors.primary1,
                  ),
                  SizedBox(height: 0.4.h),
                  text_widget(
                      "What are your main interests\nwhile traveling?".tr,
                      // fontSize: 16.sp,
                      fontWeight: FontWeight.w600),
                  SizedBox(height: 3.h),
                  ...List.generate(interestsList.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: onPress(
                        ontap: () {
                          if (!currentUser.interests
                              .contains(interestsList[index])) {
                            if (currentUser.interests.length < 3) {
                              currentUser.interests.add(interestsList[index]);
                            }
                          } else if (currentUser.interests
                              .contains(interestsList[index])) {
                            currentUser.interests.remove(interestsList[index]);
                          }
                          setState(() {});
                          print(currentUser.interests.length);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: const Color(0xffC8C8C8),
                              ),
                              borderRadius: BorderRadius.circular(40)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18.0, vertical: 15),
                            child: Row(
                              children: [
                                Expanded(
                                  child: text_widget(
                                    interestsList[index],
                                    fontSize: 15.sp,
                                    color: currentUser.interests
                                            .contains(interestsList[index])
                                        ? Colors.black
                                        : const Color(0xffBABABA),
                                  ),
                                ),
                                currentUser.interests
                                        .contains(interestsList[index])
                                    ? Image.asset(
                                        "assets/icons/done.png",
                                        height: 2.5.h,
                                      )
                                    : const SizedBox()
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  SizedBox(height: 6.h),
                  gradientButton("Next".tr, font: 16, txtColor: MyColors.white,
                      ontap: () async {
                    if (currentUser.interests.isEmpty) {
                      EasyLoading.showInfo('Select at least 1 interest'.tr);
                      return;
                    }
                    await Get.find<FirestoreServices>().updateUser(currentUser);

                    setState(() {
                      selectPage++;
                    });
                    controller.animateToPage(selectPage,
                        duration: const Duration(microseconds: 300),
                        curve: Curves.linear);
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
            Image.asset(
              "assets/icons/login.png",
              fit: BoxFit.fill,
            ),
          ],
        ),
      ),
    );
  }

  Widget accommodation() {
    return SingleChildScrollView(
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      selectPage == 0
                          ? const SizedBox()
                          : Image.asset(
                              "assets/icons/back.png",
                              height: 2.4.h,
                              color: Colors.transparent,
                            ),
                      const Spacer(),
                      Center(
                        child: Image.asset(
                          "assets/icons/Dark.png",
                          height: 4.4.h,
                        ),
                      ),
                      const Spacer(),
                      selectPage == 0
                          ? const SizedBox()
                          : Image.asset(
                              "assets/icons/back.png",
                              height: 2.4.h,
                              color: Colors.transparent,
                            ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  text_widget(
                    "Travel Style",
                    fontSize: 18.6.sp,
                    fontWeight: FontWeight.bold,
                    color: MyColors.primary1,
                  ),
                  SizedBox(height: 0.4.h),
                  text_widget("What type of accommodation do\nyou prefer?",
                      // fontSize: 16.sp,
                      fontWeight: FontWeight.w600),
                  SizedBox(height: 3.h),
                  ...List.generate(p3.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: onPress(
                        ontap: () {
                          if (!currentUser.preferedAccomodations
                              .contains(p3[index])) {
                            if (currentUser.preferedAccomodations.length < 3) {
                              currentUser.preferedAccomodations.add(p3[index]);
                            }
                          } else if (currentUser.preferedAccomodations
                              .contains(p3[index])) {
                            currentUser.preferedAccomodations.remove(p3[index]);
                          }
                          setState(() {});
                          print(currentUser.interests.length);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: const Color(0xffC8C8C8),
                              ),
                              borderRadius: BorderRadius.circular(40)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18.0, vertical: 15),
                            child: Row(
                              children: [
                                Expanded(
                                  child: text_widget(
                                    p3[index],
                                    fontSize: 15.sp,
                                    color: currentUser.preferedAccomodations
                                            .contains(p3[index])
                                        ? Colors.black
                                        : const Color(0xffBABABA),
                                  ),
                                ),
                                currentUser.preferedAccomodations
                                        .contains(p3[index])
                                    ? Image.asset(
                                        "assets/icons/done.png",
                                        height: 2.5.h,
                                      )
                                    : const SizedBox()
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  SizedBox(height: 6.h),
                  gradientButton("Next".tr, font: 16, txtColor: MyColors.white,
                      ontap: () async {
                    if (currentUser.preferedAccomodations.isEmpty) {
                      EasyLoading.showInfo('Select at least 1 Accomodation');
                      return;
                    }
                    await Get.find<FirestoreServices>().updateUser(currentUser);
                    setState(() {
                      selectPage++;
                    });
                    controller.animateToPage(selectPage,
                        duration: const Duration(microseconds: 300),
                        curve: Curves.linear);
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
            Image.asset(
              "assets/icons/login.png",
              fit: BoxFit.fill,
            ),
          ],
        ),
      ),
    );
  }

  Widget connections() {
    return SingleChildScrollView(
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      selectPage == 0
                          ? const SizedBox()
                          : Image.asset(
                              "assets/icons/back.png",
                              height: 2.4.h,
                              color: Colors.transparent,
                            ),
                      const Spacer(),
                      Center(
                        child: Image.asset(
                          "assets/icons/Dark.png",
                          height: 4.4.h,
                        ),
                      ),
                      const Spacer(),
                      selectPage == 0
                          ? const SizedBox()
                          : Image.asset(
                              "assets/icons/back.png",
                              height: 2.4.h,
                              color: Colors.transparent,
                            ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  text_widget(
                    "Travel Style",
                    fontSize: 18.6.sp,
                    fontWeight: FontWeight.bold,
                    color: MyColors.primary1,
                  ),
                  SizedBox(height: 0.4.h),
                  text_widget(
                      "What are you looking for - what\nconnections do you want to\nmake?",
                      // fontSize: 16.sp,
                      fontWeight: FontWeight.w600),
                  SizedBox(height: 3.h),
                  ...List.generate(p4.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: onPress(
                        ontap: () {
                          if (!currentUser.connectionTypes
                              .contains(p4[index])) {
                            currentUser.connectionTypes.add(p4[index]);
                          } else if (currentUser.connectionTypes
                              .contains(p4[index])) {
                            currentUser.connectionTypes.remove(p4[index]);
                          }
                          setState(() {});
                          print(currentUser.interests.length);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: const Color(0xffC8C8C8),
                              ),
                              borderRadius: BorderRadius.circular(40)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18.0, vertical: 15),
                            child: Row(
                              children: [
                                Expanded(
                                  child: text_widget(
                                    p4[index],
                                    fontSize: 15.sp,
                                    color: currentUser.connectionTypes
                                            .contains(p4[index])
                                        ? Colors.black
                                        : const Color(0xffBABABA),
                                  ),
                                ),
                                currentUser.connectionTypes.contains(p4[index])
                                    ? Image.asset(
                                        "assets/icons/done.png",
                                        height: 2.5.h,
                                      )
                                    : const SizedBox()
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  SizedBox(height: 6.h),
                  gradientButton("Next".tr, font: 16, txtColor: MyColors.white,
                      ontap: () async {
                    if (currentUser.connectionTypes.isEmpty) {
                      EasyLoading.showInfo('Select at least 1 Connection');
                      return;
                    }
                    await Get.find<FirestoreServices>().updateUser(currentUser);
                    setState(() {
                      selectPage++;
                    });
                    controller.animateToPage(selectPage,
                        duration: const Duration(microseconds: 300),
                        curve: Curves.linear);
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
            Image.asset(
              "assets/icons/login.png",
              fit: BoxFit.fill,
            ),
          ],
        ),
      ),
    );
  }

  Widget regions() {
    return SingleChildScrollView(
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      selectPage == 0
                          ? const SizedBox()
                          : Image.asset(
                              "assets/icons/back.png",
                              height: 2.4.h,
                              color: Colors.transparent,
                            ),
                      const Spacer(),
                      Center(
                        child: Image.asset(
                          "assets/icons/Dark.png",
                          height: 4.4.h,
                        ),
                      ),
                      const Spacer(),
                      selectPage == 0
                          ? const SizedBox()
                          : Image.asset(
                              "assets/icons/back.png",
                              height: 2.4.h,
                              color: Colors.transparent,
                            ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  text_widget(
                    "Travel Style",
                    fontSize: 18.6.sp,
                    fontWeight: FontWeight.bold,
                    color: MyColors.primary1,
                  ),
                  SizedBox(height: 0.4.h),
                  text_widget("Which regions do you most want\nto explore ?",
                      // fontSize: 16.sp,
                      fontWeight: FontWeight.w600),
                  SizedBox(height: 3.h),
                  ...List.generate(p5.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: onPress(
                        ontap: () {
                          if (!currentUser.preferedRegions
                              .contains(p5[index])) {
                            if (currentUser.preferedRegions.length < 3) {
                              currentUser.preferedRegions.add(p5[index]);
                            }
                          } else if (currentUser.preferedRegions
                              .contains(p5[index])) {
                            currentUser.preferedRegions.remove(p5[index]);
                          }
                          setState(() {});
                          print(currentUser.interests.length);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: const Color(0xffC8C8C8),
                              ),
                              borderRadius: BorderRadius.circular(40)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18.0, vertical: 15),
                            child: Row(
                              children: [
                                Expanded(
                                  child: text_widget(
                                    p5[index],
                                    fontSize: 15.sp,
                                    color: currentUser.preferedRegions
                                            .contains(p5[index])
                                        ? Colors.black
                                        : const Color(0xffBABABA),
                                  ),
                                ),
                                currentUser.preferedRegions.contains(p5[index])
                                    ? Image.asset(
                                        "assets/icons/done.png",
                                        height: 2.5.h,
                                      )
                                    : const SizedBox()
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  SizedBox(height: 6.h),
                  gradientButton("Next".tr, font: 16, txtColor: MyColors.white,
                      ontap: () async {
                    if (currentUser.preferedRegions.isEmpty) {
                      EasyLoading.showInfo('Select at least 1 Region');
                      return;
                    }
                    await Get.find<FirestoreServices>().updateUser(currentUser);

                    setState(() {
                      selectPage++;
                    });
                    controller.animateToPage(selectPage,
                        duration: const Duration(microseconds: 300),
                        curve: Curves.linear);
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
            Image.asset(
              "assets/icons/login.png",
              fit: BoxFit.fill,
            ),
          ],
        ),
      ),
    );
  }

  Widget languages() {
    return SingleChildScrollView(
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      selectPage == 0
                          ? const SizedBox()
                          : Image.asset(
                              "assets/icons/back.png",
                              height: 2.4.h,
                              color: Colors.transparent,
                            ),
                      const Spacer(),
                      Center(
                        child: Image.asset(
                          "assets/icons/Dark.png",
                          height: 4.4.h,
                        ),
                      ),
                      const Spacer(),
                      selectPage == 0
                          ? const SizedBox()
                          : Image.asset(
                              "assets/icons/back.png",
                              height: 2.4.h,
                              color: Colors.transparent,
                            ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  text_widget(
                    "Travel Style",
                    fontSize: 18.6.sp,
                    fontWeight: FontWeight.bold,
                    color: MyColors.primary1,
                  ),
                  SizedBox(height: 0.4.h),
                  text_widget("Which languages do you speak?",
                      // fontSize: 16.sp,
                      fontWeight: FontWeight.w600),
                  SizedBox(height: 3.h),
                  ...List.generate(p6.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      child: onPress(
                        ontap: () {
                          if (!currentUser.languages.contains(p6[index])) {
                            currentUser.languages.add(p6[index]);
                          } else if (currentUser.languages
                              .contains(p6[index])) {
                            currentUser.languages.remove(p6[index]);
                          }
                          setState(() {});
                          print(currentUser.interests.length);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: const Color(0xffC8C8C8),
                              ),
                              borderRadius: BorderRadius.circular(40)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18.0, vertical: 15),
                            child: Row(
                              children: [
                                Expanded(
                                  child: text_widget(
                                    p6[index],
                                    fontSize: 15.sp,
                                    color: currentUser.languages
                                            .contains(p6[index])
                                        ? Colors.black
                                        : const Color(0xffBABABA),
                                  ),
                                ),
                                currentUser.languages.contains(p6[index])
                                    ? Image.asset(
                                        "assets/icons/done.png",
                                        height: 2.5.h,
                                      )
                                    : const SizedBox()
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  SizedBox(height: 6.h),
                  gradientButton("Next".tr, font: 16, txtColor: MyColors.white,
                      ontap: () async {
                    if (currentUser.languages.isEmpty) {
                      EasyLoading.showInfo('Select at least 1 Language');
                      return;
                    }
                    await Get.find<FirestoreServices>().updateUser(currentUser);
                    Get.to(const SubscriptionPage());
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
            Image.asset(
              "assets/icons/login.png",
              fit: BoxFit.fill,
            ),
          ],
        ),
      ),
    );
  }
}
