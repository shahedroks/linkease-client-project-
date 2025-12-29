import 'dart:io';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:paginate_firestore/paginate_firestore.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/group.dart';
import 'package:traveler/models/post.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/auth/profile_detail.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_field.dart';
import 'package:traveler/widgets/txt_widget.dart';

import '../services/firestoreServices.dart';

class ChangeDone extends StatefulWidget {
  const ChangeDone({Key? key}) : super(key: key);

  @override
  State<ChangeDone> createState() => _ChangeDoneState();
}

class _ChangeDoneState extends State<ChangeDone> {
  final List<String> gender = [
    "English",
    "German",
    "Spanish",
    "French",
    "Other",
  ];
  String? selectedValue1;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
            width: 80.w,
            // height: 45.h,

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            // color: Color(0xfff9f8f6),

            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 1.4.h),
                  Row(
                    children: [
                      const Spacer(),
                      onPress(
                          ontap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.black,
                          ))
                    ],
                  ),
                  SizedBox(height: 1.4.h),
                  Center(
                    child: text_widget("Change Language",
                        color: MyColors.black,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 3.h),
                  text_widget("Select Language",
                      fontSize: 14.sp, fontWeight: FontWeight.w600),
                  SizedBox(height: 1.5.h),
                  customDropDown(gender, "Choose Language", selectedValue1,
                      (val) {
                    setState(() {
                      selectedValue1 = val;
                    });
                  }),
                  SizedBox(height: 4.h),
                  Center(
                    child: gradientButton("Save",
                        font: 16, txtColor: MyColors.white, ontap: () {
                      Navigator.pop(context);

                      //  Get.to(LoginPage());
                    },
                        width: 45,
                        radius: BorderRadius.circular(40),
                        height: 4.5,
                        isColor: true,
                        clr: MyColors.primary),
                  ),
                  SizedBox(height: 1.h),
                ],
              ),
            )),
      ),
    );
  }
}

class TutorialPop extends StatefulWidget {
  const TutorialPop({Key? key}) : super(key: key);

  @override
  State<TutorialPop> createState() => _TutorialPopState();
}

class _TutorialPopState extends State<TutorialPop> {
  String? selectedValue1;
  int selectPage = 0;
  PageController controller = PageController();

  @override
  void initState() {
    super.initState();
  }

  todo() async {
    currentUser.isNew = false;
    await Get.find<FirestoreServices>().updateUser(currentUser);
    currentUser = await Get.put(FirestoreServices()).getUser(currentUser.id) ??
        UserModel();
    print(currentUser.isNew);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
            width: 85.w,
            // height: ,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            // color: Color(0xfff9f8f6),

            child: SizedBox(
              height: selectPage == 0 ? 43.h : 26.h,
              child: PageView(
                controller: controller,
                onPageChanged: (value) {
                  setState(() {
                    selectPage = value;
                  });
                },
                children: [
                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 1.4.h),
                        // Center(
                        //   child: SmoothPageIndicator(
                        //     controller: controller,
                        //     count: 2,
                        //     axisDirection: Axis.horizontal,
                        //     effect: WormEffect(
                        //         dotColor: Colors.grey.withOpacity(0.3),
                        //         activeDotColor: MyColors.primary,
                        //         dotHeight: 1.h,
                        //         dotWidth: 1.h),
                        //   ),
                        // ),
                        Row(
                          children: [
                            Image.asset(
                              'assets/images/swipe-left.gif',
                              height: 14.h,
                            ),
                            const Spacer(),
                            Image.asset(
                              'assets/images/swipe-right.gif',
                              height: 14.h,
                            ),
                          ],
                        ),
                        SizedBox(height: 1.4.h),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: text_widget(
                                  "Swipe to the left to explore more travelers / families"
                                      .tr,
                                  color: MyColors.primary1,
                                  textAlign: TextAlign.center,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                              width: 2.w,
                            ),
                            // const Spacer(),
                            Expanded(
                              child: text_widget(
                                  "Swipe to the right to Like a traveler / family and give a heart ❤️"
                                      .tr,
                                  color: MyColors.primary1,
                                  textAlign: TextAlign.center,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        SizedBox(height: 1.4.h),

                        Center(
                          child: text_widget(
                              "If you like someone, the one will be notified and can like you back. Maybe will you match quite well 🤗"
                                  .tr,
                              color: MyColors.black,
                              textAlign: TextAlign.center,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400),
                        ),
                        SizedBox(height: 3.h),
                        Row(
                          children: [
                            const Spacer(),
                            onPress(
                                ontap: () async {
                                  if (selectPage == 1) {
                                    await todo();
                                    Navigator.pop(context);
                                  } else {
                                    setState(() {
                                      selectPage++;
                                    });
                                    controller.animateToPage(selectPage,
                                        duration:
                                            const Duration(microseconds: 300),
                                        curve: Curves.linear);
                                  }
                                },
                                child: Image.asset(
                                  "assets/icons/ar.png",
                                  height: 5.h,
                                )),
                            const Spacer(),
                          ],
                        ),
                        SizedBox(height: 1.h),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 1.4.h),
                        Center(
                          child: SmoothPageIndicator(
                            controller: controller,
                            count: 2,
                            axisDirection: Axis.horizontal,
                            effect: WormEffect(
                                dotColor: Colors.grey.withOpacity(0.3),
                                activeDotColor: MyColors.primary,
                                dotHeight: 1.h,
                                dotWidth: 1.h),
                          ),
                        ),
                        SizedBox(height: 1.4.h),
                        Center(
                          child: text_widget("Use Filters".tr,
                              color: MyColors.primary1,
                              fontSize: 17.sp,
                              fontWeight: FontWeight.w600),
                        ),
                        SizedBox(height: 1.h),
                        Center(
                          child: text_widget(
                              " to get more personalized suggestions".tr,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400),
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            SizedBox(width: 3.w),
                            const Spacer(),
                            onPress(
                                ontap: () async {
                                  if (selectPage == 1) {
                                    await todo();
                                    Navigator.pop(context);
                                  } else {
                                    setState(() {
                                      selectPage++;
                                    });
                                    controller.animateToPage(selectPage,
                                        duration:
                                            const Duration(microseconds: 300),
                                        curve: Curves.linear);
                                  }
                                },
                                child: Image.asset(
                                  "assets/icons/ar.png",
                                  height: 5.h,
                                )),
                            const Spacer(),
                          ],
                        ),
                        SizedBox(height: 1.h),
                      ],
                    ),
                  ),
                ],
              ),
            )),
      ),
    );
  }
}

class WriteBio extends StatefulWidget {
  const WriteBio({Key? key}) : super(key: key);

  @override
  State<WriteBio> createState() => _WriteBioState();
}

class _WriteBioState extends State<WriteBio> {
  TextEditingController bio = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    bio.text = currentUser.bio;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
            width: 80.w,
            // height: 45.h,

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            // color: Color(0xfff9f8f6),

            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 1.4.h),
                  Row(
                    children: [
                      onPress(
                          ontap: () {},
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.transparent,
                          )),
                      const Spacer(),
                      Center(
                        child: text_widget("About Yourself".tr,
                            color: MyColors.black,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600),
                      ),
                      const Spacer(),
                      onPress(
                          ontap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.black,
                          ))
                    ],
                  ),
                  SizedBox(height: 2.h),
                  text_widget("Write bio".tr,
                      fontSize: 14.sp, fontWeight: FontWeight.w600),
                  SizedBox(height: 1.5.h),
                  bioField(
                    "Write bio".tr,
                    controller: bio,
                    fillColor: Colors.white,
                    mainTxtColor: Colors.black,
                    obsecure: false,
                    radius: 22,
                    line: 5,
                    hintColor: const Color(0xff1E1E1E),
                    bColor: const Color(0xffDFDFDF),
                  ),
                  SizedBox(height: 4.h),
                  Center(
                    child: gradientButton("Save".tr,
                        font: 16, txtColor: MyColors.white, ontap: () async {
                      if (bio.text.isEmpty) {
                        EasyLoading.showInfo('Bio can not be empty!');
                        return;
                      }
                      currentUser.bio = bio.text;
                      await Get.find<FirestoreServices>()
                          .updateUser(currentUser);
                      Navigator.pop(context);

                      //  Get.to(LoginPage());
                    },
                        width: 45,
                        radius: BorderRadius.circular(40),
                        height: 4.5,
                        isColor: true,
                        clr: MyColors.primary),
                  ),
                  SizedBox(height: 1.h),
                ],
              ),
            )),
      ),
    );
  }
}

class DiscustionTopic extends StatefulWidget {
  GroupModel group;
  DiscustionTopic(this.group, {Key? key}) : super(key: key);

  @override
  State<DiscustionTopic> createState() => _DiscustionTopicState();
}

class _DiscustionTopicState extends State<DiscustionTopic> {
  TextEditingController name = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
            width: 80.w,
            // height: 45.h,

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            // color: Color(0xfff9f8f6),

            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 1.4.h),
                  Row(
                    children: [
                      const Spacer(),
                      onPress(
                          ontap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.black,
                          ))
                    ],
                  ),
                  SizedBox(height: 1.4.h),
                  Center(
                    child: text_widget("Add a Discussion Topic".tr,
                        color: MyColors.black,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 3.h),
                  text_widget("Topic Name".tr,
                      fontSize: 14.sp, fontWeight: FontWeight.w600),
                  SizedBox(height: 1.5.h),
                  textFieldWithPrefixSuffuxIconAndHintText(
                    "Enter Name".tr,
                    controller: name,
                    fillColor: Colors.white,
                    mainTxtColor: Colors.black,
                    obsecure: false,
                    radius: 40,
                    // line: 5,
                    hintColor: const Color(0xff1E1E1E),

                    bColor: const Color(0xffDFDFDF),
                  ),
                  SizedBox(height: 4.h),
                  Center(
                    child: gradientButton("Add Topic".tr,
                        font: 16, txtColor: MyColors.white, ontap: () async {
                      //Add topic in widget.group and update group

                      if (name.text.isNotEmpty) {
                        widget.group.topics.add(name.text);
                        await FirebaseFirestore.instance
                            .collection('groups')
                            .doc(widget.group.id)
                            .set(
                                widget.group.toJSON(), SetOptions(merge: true));

                        Navigator.pop(context);
                      }
                    },
                        width: 45,
                        radius: BorderRadius.circular(40),
                        height: 4.5,
                        isColor: true,
                        clr: MyColors.primary),
                  ),
                  SizedBox(height: 1.h),
                ],
              ),
            )),
      ),
    );
  }
}

class AddGroup extends StatefulWidget {
  const AddGroup({Key? key}) : super(key: key);

  @override
  State<AddGroup> createState() => _AddGroupState();
}

class _AddGroupState extends State<AddGroup> {
  final List<String> gender = [
    "English",
    "German",
    "Spanish",
    "French",
    "Other",
  ];
  final List<String> group = [
    "Sailor",
    "Backpacker",
    "Traveling Family",
    "Solo-Traveler",
    "Camper",
    "Digital Nomad",
    "Traveling couple",
  ];
  final List<String> country = [
    "Afghanistan",
    "Albania",
    "Algeria",
    "Andorra",
    "Angola",
    "Antigua and Barbuda",
    "Argentina",
    "Armenia",
    "Australia",
    "Thailand",
    "Austria",
    "Azerbaijan",
    "Bahamas",
    "Bahrain",
    "Bangladesh",
    "Barbados",
    "Belarus",
    "Belgium",
    "Belize",
    "Benin",
    "Bhutan",
    "Bolivia",
    "Bosnia and Herzegovina",
    "Botswana",
    "Brazil",
    "Brunei",
    "Bulgaria",
    "Burkina Faso",
    "Burundi",
    "Canada",
    "Chile",
    "China",
    "Colombia",
    "Croatia",
    "Cuba",
    "Denmark",
    "Egypt",
    "Ethiopia",
    "Finland",
    "France",
    "Germany",
    "Greece",
    "India",
    "Indonesia",
    "Iran",
    "Iraq",
    "Ireland",
    "Israel",
    "Italy",
    "Jamaica",
    "Japan",
    "Kenya",
    "Mexico",
    "Netherlands",
    "New Zealand",
    "Nigeria",
    "Norway",
    "Pakistan",
    "Philippines",
    "Poland",
    "Portugal",
    "Russia",
    "Saudi Arabia",
    "South Africa",
    "South Korea",
    "Spain",
    "Sweden",
    "Switzerland",
    "Turkey",
    "United Kingdom",
    "United States",
    "Vietnam",
  ];

  final List<String> language = [
    "English",
    "German",
    "Spanish",
    "French",
    "Other",
  ];

  bool public = true;
  String? selectedValue1;
  String? groupFor;
  String? countryName;
  String? languages;
  TextEditingController name = TextEditingController();
  TextEditingController description = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
            width: 90.w,
            // height: 45.h,

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            // color: Color(0xfff9f8f6),

            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // SizedBox(height: 1.4.h),
                    Row(
                      children: [
                        const Spacer(),
                        onPress(
                            ontap: () {
                              Navigator.pop(context);
                            },
                            child: const Icon(
                              Remix.close_fill,
                              color: Colors.black,
                            ))
                      ],
                    ),
                    SizedBox(height: 1.4.h),

                    Center(
                      child: text_widget("Create Group",
                          color: MyColors.black,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 3.h),
                    text_widget("Group Name".tr,
                        fontSize: 14.sp, fontWeight: FontWeight.w600),
                    SizedBox(height: 1.h),
                    textFieldWithPrefixSuffuxIconAndHintText(
                      "Group Name".tr,
                      controller: name,
                      fillColor: Colors.white,
                      mainTxtColor: Colors.black,
                      obsecure: false,
                      radius: 40,
                      padd: 8,

                      // line: 5,
                      hintColor: const Color(0xff1E1E1E),

                      bColor: const Color(0xffDFDFDF),
                    ),
                    SizedBox(height: 2.h),
                    text_widget("Description".tr,
                        fontSize: 14.sp, fontWeight: FontWeight.w600),
                    SizedBox(height: 1.h),
                    textFieldWithPrefixSuffuxIconAndHintText(
                      "Description".tr,
                      controller: description,
                      fillColor: Colors.white,
                      mainTxtColor: Colors.black,
                      obsecure: false,
                      radius: 40,
                      padd: 8,

                      // line: 5,
                      hintColor: const Color(0xff1E1E1E),

                      bColor: const Color(0xffDFDFDF),
                    ),
                    SizedBox(height: 2.h),
                    text_widget("Group For".tr,
                        fontSize: 14.sp, fontWeight: FontWeight.w600),
                    SizedBox(height: 1.h),
                    customDropDown(group, "Group For".tr, groupFor, (val) {
                      setState(() {
                        groupFor = val ?? '';
                      });
                    }),
                    SizedBox(height: 2.h),
                    text_widget("Country (optional)".tr,
                        fontSize: 14.sp, fontWeight: FontWeight.w600),
                    SizedBox(height: 1.h),
                    customDropDown(country, "Select Country".tr, countryName,
                        (val) {
                      setState(() {
                        countryName = val;
                      });
                    }),
                    SizedBox(height: 2.h),
                    text_widget("Language".tr,
                        fontSize: 14.sp, fontWeight: FontWeight.w600),
                    SizedBox(height: 1.h),
                    customDropDown(language, "Choose Language".tr, languages,
                        (val) {
                      setState(() {
                        languages = val;
                      });
                    }),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        text_widget(
                          "Public Group".tr,
                          fontSize: 15.sp,
                        ),
                        const Spacer(),
                        Transform.scale(
                            scale:
                                0.8, // Adjust this value to make it smaller (e.g., 0.7, 0.6)
                            child: Switch(
                                value: public,
                                thumbColor:
                                    WidgetStateProperty.all(MyColors.primary1),
                                activeTrackColor: const Color(0xffF3F3F3),
                                inactiveTrackColor: const Color(0xffF3F3F3),
                                trackOutlineColor:
                                    WidgetStateProperty.all(Colors.transparent),
                                onChanged: (value) {
                                  setState(() {
                                    public = value;
                                  });
                                })),
                      ],
                    ),

                    // SizedBox(height: 4.h),
                    // Center(
                    //   child: gradientButton("Invite Users",
                    //       font: 15, txtColor: MyColors.primary, ontap: () {
                    //     Navigator.pop(context);

                    //     //  Get.to(LoginPage());
                    //   },
                    //       width: 75,
                    //       radius: BorderRadius.circular(40),
                    //       height: 5,
                    //       isColor: false,
                    //       clr: Colors.white),
                    // ),
                    SizedBox(height: 2.h),
                    Center(
                      child: gradientButton("Create Group".tr,
                          font: 15, txtColor: MyColors.white, ontap: () async {
                        if (languages != null &&
                            groupFor != null &&
                            description.text.isNotEmpty &&
                            name.text.isNotEmpty) {
                          GroupModel group = GroupModel();

                          group.id = FirebaseFirestore.instance
                              .collection('groups')
                              .doc()
                              .id;
                          group.ownerId = currentUser.id;
                          group.country = countryName ?? '';
                          group.language = languages ?? '';
                          group.groupFor = groupFor ?? '';
                          group.description = description.text;
                          group.groupName = name.text;
                          group.public = public;

                          await FirebaseFirestore.instance
                              .collection('groups')
                              .doc(group.id)
                              .set(group.toJSON());
                          Navigator.pop(context);
                        } else {
                          EasyLoading.showInfo('Missing Information(s)');
                        }
                      },
                          width: 75,
                          radius: BorderRadius.circular(40),
                          height: 5,
                          isColor: false,
                          clr: MyColors.primary),
                    ),
                    SizedBox(height: 1.h),
                  ],
                ),
              ),
            )),
      ),
    );
  }
}

class AddPost extends StatefulWidget {
  const AddPost({Key? key}) : super(key: key);

  @override
  State<AddPost> createState() => _AddPostState();
}

class _AddPostState extends State<AddPost> {
  TextEditingController desc = TextEditingController();
  bool public = false;
  String? selectedValue1;
  PostModel post = PostModel();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 80.w,
            child: Row(
              children: [
                const Spacer(),
                onPress(
                    ontap: () {
                      desc.text = '';
                      myFile = null;
                      setState(() {});
                      Navigator.pop(context);
                    },
                    child: const Icon(
                      Remix.close_fill,
                      color: Colors.white,
                    )),
              ],
            ),
          ),
          SizedBox(height: 1.4.h),
          Container(
              width: 97.w,
              height: 90.h,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20), color: Colors.white),
              // color: Color(0xfff9f8f6),

              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 1.4.h),
                      Row(
                        children: [
                          onPress(
                            ontap: () {
                              Get.back();
                            },
                            child: Icon(
                              Icons.arrow_back,
                              size: 2.5.h,
                            ),
                          ),
                          SizedBox(width: 2.w),
                          text_widget("Create Post".tr,
                              color: MyColors.black,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600),
                          const Spacer(),
                          gradientButton("Post",
                              font: 13,
                              txtColor: MyColors.white, ontap: () async {
                            EasyLoading.show();
                            post.description = desc.text;
                            post.userImage = currentUser.profileImage;
                            post.userName = currentUser.name;
                            post.userId = currentUser.id;
                            if (myFile != null) {
                              post.postImage =
                                  await uploadPic('posts', myFile!);
                            }
                            myFile = null;
                            post.id = FirebaseFirestore.instance
                                .collection('posts')
                                .doc()
                                .id;
                            await FirebaseFirestore.instance
                                .collection('posts')
                                .doc(post.id)
                                .set(post.toJSON());
                            desc.text = '';
                            myFile = null;
                            setState(() {});
                            EasyLoading.dismiss();
                            Navigator.pop(context);

                            //  Get.to(LoginPage());
                          },
                              width: 25,
                              radius: BorderRadius.circular(40),
                              height: 3.5,
                              isColor: true,
                              clr: MyColors.primary),
                        ],
                      ),
                      SizedBox(height: 3.h),
                      textFieldWithPrefixSuffuxIconAndHintText(
                        "Say Something",
                        controller: desc,
                        fillColor: Colors.white,
                        mainTxtColor: Colors.black,
                        obsecure: false,
                        radius: 22,
                        line: 10,
                        hintColor: const Color(0xff1E1E1E),
                        bColor: const Color(0xffDFDFDF),
                      ),
                      SizedBox(height: 4.h),
                      if (myFile != null)
                        Stack(
                          children: [
                            Image.file(
                              myFile ?? File(''),
                              height: 40.h,
                              width: Get.width,
                              fit: BoxFit.cover,
                            ),
                            Positioned(
                              right: 5,
                              top: 5,
                              child: InkWell(
                                onTap: () {
                                  myFile = null;
                                  setState(() {});
                                },
                                child: CircleAvatar(
                                    backgroundColor: Colors.white,
                                    radius: 1.2.h,
                                    child: Icon(
                                      Icons.close,
                                      color: Colors.black,
                                      size: 1.5.h,
                                    )),
                              ),
                            )
                          ],
                        ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Image.asset(
                          //   "assets/icons/pp1.png",
                          //   height: 2.5.h,
                          // ),
                          InkWell(
                            onTap: () async {
                              myFile =
                                  await getFile('Select Profile Image'.tr, 2);
                              setState(() {});
                            },
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/icons/pp2.png",
                                  height: 2.5.h,
                                ),
                                SizedBox(width: 1.5.w),
                                text_widget("Add Image".tr,
                                    fontSize: 14.5.sp,
                                    color: Colors.grey.shade600),
                              ],
                            ),
                          ),

                          const Spacer(),
                          // Image.asset(
                          //   "assets/icons/pp3.png",
                          //   height: 2.5.h,
                          // ),
                          // Image.asset(
                          //   "assets/icons/pp4.png",
                          //   height: 2.5.h,
                          // ),
                          const SizedBox(),
                          text_widget(
                            "Public".tr,
                            fontSize: 14.sp,
                          ),
                          // SizedBox(width: 3.w),
                          Transform.scale(
                            scale: 0.8,
                            child: Switch(
                                value: post.public,
                                activeTrackColor: MyColors.primary,
                                onChanged: (value) {
                                  setState(() {
                                    post.public = value;
                                  });
                                }),
                          ),
                        ],
                      ),
                      // SizedBox(height: 1.h),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

Future<File?> getFile(String title, int type) async {
  FilePickerResult? result = await FilePicker.platform
      .pickFiles(dialogTitle: title, type: FileType.values[type]);

  if (result != null) {
    profileImag = result.files.single.path!;
    return File(result.files.single.path!);
  }
  return null;
}

String profileImag = '';
File? myFile;

class UpdateList extends StatefulWidget {
  List<String> list;
  List<dynamic> mainList;
  String title;

  UpdateList(
      {Key? key,
      required this.list,
      required this.mainList,
      required this.title})
      : super(key: key);

  @override
  State<UpdateList> createState() => _UpdateListState();
}

class _UpdateListState extends State<UpdateList> {
  TextEditingController bio = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {});
  }

  @override
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          width: 90.w,
          height: 75.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 1.4.h),
                Row(
                  children: [
                    const Spacer(),
                    onPress(
                      ontap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Remix.close_fill,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.4.h),
                Center(
                  child: text_widget(
                    "Update ${widget.title}",
                    color: MyColors.black,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 3.h),
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: widget.list.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: onPress(
                          ontap: () {
                            // Toggle the item in the mainList
                            if (!widget.mainList.contains(widget.list[index])) {
                              widget.mainList.add(widget.list[index]);
                            } else {
                              widget.mainList.remove(widget.list[index]);
                            }
                            setState(() {});
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border:
                                  Border.all(color: const Color(0xffC8C8C8)),
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18.0, vertical: 15),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: text_widget(
                                      widget.list[index],
                                      fontSize: 15.sp,
                                      color: widget.mainList
                                              .contains(widget.list[index])
                                          ? Colors.black
                                          : const Color(0xffBABABA),
                                    ),
                                  ),
                                  widget.mainList.contains(widget.list[index])
                                      ? Image.asset(
                                          "assets/icons/done.png",
                                          height: 2.5.h,
                                        )
                                      : const SizedBox(),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 4.h),
                Center(
                  child: gradientButton(
                    "Save",
                    font: 16,
                    txtColor: MyColors.white,
                    ontap: () async {
                      // Dynamically update the corresponding list in currentUser
                      switch (widget.title) {
                        case "Interests":
                          currentUser.interests = widget.mainList;
                          break;
                        case "Preferred Accommodations":
                          currentUser.preferedAccomodations = widget.mainList;
                          break;
                        case "Connection Types":
                          currentUser.connectionTypes = widget.mainList;
                          break;
                        case "Preferred Regions":
                          currentUser.preferedRegions = widget.mainList;
                          break;
                        case "Traveler Kinds":
                          currentUser.travelerKinds = widget.mainList;
                          break;
                        case "Languages":
                          currentUser.languages = widget.mainList;
                          break;
                      }

                      // Save the updated user to Firestore
                      await Get.find<FirestoreServices>()
                          .updateUser(currentUser);
                      currentUser = await Get.find<FirestoreServices>()
                              .getUser(currentUser.id) ??
                          UserModel();
                      Navigator.pop(context);
                    },
                    width: 45,
                    radius: BorderRadius.circular(40),
                    height: 4.5,
                    isColor: true,
                    clr: MyColors.primary,
                  ),
                ),
                SizedBox(height: 1.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ComingSoon extends StatefulWidget {
  const ComingSoon({Key? key}) : super(key: key);

  @override
  State<ComingSoon> createState() => _ComingSoonState();
}

class _ComingSoonState extends State<ComingSoon> {
  TextEditingController bio = TextEditingController();
  @override
  void initState() {}

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
            width: 80.w,
            // height: 45.h,

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            // color: Color(0xfff9f8f6),

            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 1.4.h),
                  Row(
                    children: [
                      onPress(
                          ontap: () {},
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.transparent,
                          )),
                      const Spacer(),
                      const Spacer(),
                      onPress(
                          ontap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.black,
                          ))
                    ],
                  ),
                  Center(
                    child: Image.asset('assets/images/WIP.gif'),
                  ),
                  SizedBox(height: 2.h),
                  Center(
                    child: text_widget("Coming Soon....".tr,
                        fontSize: 18.sp, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 3.5.h),
                ],
              ),
            )),
      ),
    );
  }
}

class UpdateStatus extends StatefulWidget {
  const UpdateStatus({Key? key}) : super(key: key);

  @override
  State<UpdateStatus> createState() => _UpdateStatusState();
}

class _UpdateStatusState extends State<UpdateStatus> {
  TextEditingController bio = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    bio.text = currentUser.timelineStatus;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
            width: 80.w,
            // height: 45.h,

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            // color: Color(0xfff9f8f6),

            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 1.4.h),
                  Row(
                    children: [
                      onPress(
                          ontap: () {},
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.transparent,
                          )),
                      const Spacer(),
                      Center(
                        child: text_widget("Update your status message",
                            color: MyColors.black,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600),
                      ),
                      const Spacer(),
                      onPress(
                          ontap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.black,
                          ))
                    ],
                  ),
                  SizedBox(height: 2.h),
                  bioField(
                    "Write Status",
                    controller: bio,
                    fillColor: Colors.white,
                    mainTxtColor: Colors.black,
                    obsecure: false,
                    radius: 10,
                    clen: 22,
                    line: 1,
                    hintColor: const Color(0xff1E1E1E),
                    bColor: const Color(0xffDFDFDF),
                  ),
                  SizedBox(height: 4.h),
                  Center(
                    child: gradientButton("Save",
                        font: 16, txtColor: MyColors.white, ontap: () async {
                      if (bio.text.isEmpty) {
                        EasyLoading.showInfo('Status can not be empty!');
                        return;
                      }
                      currentUser.timelineStatus = bio.text;
                      await Get.find<FirestoreServices>()
                          .updateUser(currentUser);
                      Navigator.pop(context);

                      //  Get.to(LoginPage());
                    },
                        width: 45,
                        radius: BorderRadius.circular(40),
                        height: 4.5,
                        isColor: true,
                        clr: MyColors.primary),
                  ),
                  SizedBox(height: 1.h),
                ],
              ),
            )),
      ),
    );
  }
}

class AddUserstoGroup extends StatefulWidget {
  GroupModel group;
  AddUserstoGroup(this.group, {Key? key}) : super(key: key);

  @override
  State<AddUserstoGroup> createState() => _AddUserstoGroupState();
}

class _AddUserstoGroupState extends State<AddUserstoGroup> {
  TextEditingController search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
            width: 90.w,
            // height: 45.h,

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            // color: Color(0xfff9f8f6),

            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 1.4.h),
                  Row(
                    children: [
                      const Spacer(),
                      onPress(
                          ontap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.black,
                          ))
                    ],
                  ),
                  SizedBox(height: 1.4.h),
                  Center(
                    child: text_widget("Add users in group".tr,
                        color: MyColors.black,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 2.h),
                  SizedBox(
                    width: 90.w,
                    child: textFieldWithPrefixSuffuxIconAndHintText(
                      "Search here...".tr,
                      controller: search,
                      fillColor: Colors.white,
                      mainTxtColor: Colors.black,
                      obsecure: false,
                      radius: 40,
                      onChanged: (text) {
                        setState(() {});
                      },
                      hintColor: const Color(0xff1E1E1E),
                      isPrefix: true,
                      prefixIcon: "assets/icons/ss2.png",
                      isSuffix: false,
                      suffixIcon: "assets/icons/filter.png",
                      bColor: Colors.grey.shade200,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Container(
                    margin: EdgeInsets.only(top: 2.h),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10)),
                    height: 50.h,
                    width: 95.w,
                    child: PaginateFirestore(
                        key: Key(search.text),
                        onEmpty: Container(),
                        // padding: EdgeInsets.only(bottom: 13.h),
                        itemBuilder: (context, documentSnapshots, index) {
                          UserModel user = UserModel.toModel(
                              documentSnapshots[index].data()
                                  as Map<String, dynamic>);
                          if (user.id == currentUser.id) {
                            return const SizedBox();
                          } else if (user.groupsJoined
                              .contains(widget.group.id)) {
                            return const SizedBox();
                          } else {
                            return userWidgetG(user);
                          }
                        },
                        query: search.text.isEmpty
                            ? FirebaseFirestore.instance.collection('users')
                            : FirebaseFirestore.instance
                                .collection('users')
                                .where('searchParameter',
                                    arrayContains: search.text.toLowerCase()),
                        itemBuilderType: PaginateBuilderType.listView,
                        isLive: true),
                  )
                ],
              ),
            )),
      ),
    );
  }

  Padding userWidgetG(UserModel user) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        // height: 16.h,
        // width: 80.w,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: MyColors.grey.withOpacity(.4))),
        child: Row(
          children: [
            user.profileImage == ""
                ? Container(
                    height: 4.h,
                    width: 4.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Colors.white),
                    child: Center(
                      child: Icon(
                        Icons.person,
                        size: 5.h,
                        color: MyColors.primary,
                      ),
                    ),
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: FancyShimmerImage(
                        height: 4.h,
                        boxFit: BoxFit.cover,
                        width: 4.h,
                        imageUrl: user.profileImage),
                  ),
            SizedBox(width: 2.w),
            SizedBox(
              width: 55.w,
              child: Row(
                children: [
                  text_widget(user.name,
                      color: MyColors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp),
                  const Spacer(),
                  InkWell(
                    onTap: () async {
                      user.groupsJoined.add(widget.group.id);
                      await Get.find<FirestoreServices>().updateUser(user);
                    },
                    child: CircleAvatar(
                      backgroundColor: MyColors.primary,
                      radius: 1.5.h,
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class EditStatus extends StatefulWidget {
  const EditStatus({Key? key}) : super(key: key);

  @override
  State<EditStatus> createState() => _EditStatusState();
}

class _EditStatusState extends State<EditStatus> {
  TextEditingController bio = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
            width: 80.w,
            // height: 45.h,

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            // color: Color(0xfff9f8f6),

            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 1.4.h),
                  Row(
                    children: [
                      onPress(
                          ontap: () {},
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.transparent,
                          )),
                      const Spacer(),
                      Center(
                        child: text_widget("Update your status message",
                            color: MyColors.black,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600),
                      ),
                      const Spacer(),
                      onPress(
                          ontap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.black,
                          ))
                    ],
                  ),
                  SizedBox(height: 2.h),
                  bioField(
                    "Write Status",
                    controller: bio,
                    fillColor: Colors.white,
                    mainTxtColor: Colors.black,
                    obsecure: false,
                    radius: 10,
                    clen: 22,
                    line: 1,
                    hintColor: const Color(0xff1E1E1E),
                    bColor: const Color(0xffDFDFDF),
                  ),
                  SizedBox(height: 4.h),
                  Center(
                    child: gradientButton("Save",
                        font: 16, txtColor: MyColors.white, ontap: () async {
                      if (bio.text.isEmpty) {
                        EasyLoading.showInfo('Status can not be empty!');
                        return;
                      }
                      currentUser.timelineStatus = bio.text;
                      await Get.find<FirestoreServices>()
                          .updateUser(currentUser);
                      Navigator.pop(context);

                      //  Get.to(LoginPage());
                    },
                        width: 45,
                        radius: BorderRadius.circular(40),
                        height: 4.5,
                        isColor: true,
                        clr: MyColors.primary),
                  ),
                  SizedBox(height: 1.h),
                ],
              ),
            )),
      ),
    );
  }
}

class UpdateNameStatus extends StatefulWidget {
  const UpdateNameStatus({Key? key}) : super(key: key);

  @override
  State<UpdateNameStatus> createState() => _UpdateNameStatusState();
}

class _UpdateNameStatusState extends State<UpdateNameStatus> {
  TextEditingController bio = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    bio.text = currentUser.name;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
            width: 80.w,
            // height: 45.h,

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            // color: Color(0xfff9f8f6),

            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 1.4.h),
                  Row(
                    children: [
                      onPress(
                          ontap: () {},
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.transparent,
                          )),
                      const Spacer(),
                      Center(
                        child: text_widget("Update Name",
                            color: MyColors.black,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600),
                      ),
                      const Spacer(),
                      onPress(
                          ontap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.black,
                          ))
                    ],
                  ),
                  SizedBox(height: 2.h),
                  bioField(
                    "Enter Name",
                    controller: bio,
                    fillColor: Colors.white,
                    mainTxtColor: Colors.black,
                    obsecure: false,
                    radius: 10, mm: true,
                    // clen: 22,
                    line: 1,
                    hintColor: const Color(0xff1E1E1E),
                    bColor: const Color(0xffDFDFDF),
                  ),
                  SizedBox(height: 4.h),
                  Center(
                    child: gradientButton("Save",
                        font: 16, txtColor: MyColors.white, ontap: () async {
                      if (bio.text.isEmpty) {
                        EasyLoading.showInfo('Status can not be empty!');
                        return;
                      }
                      currentUser.name = bio.text;
                      await Get.find<FirestoreServices>()
                          .updateUser(currentUser);
                      Navigator.pop(context);

                      //  Get.to(LoginPage());
                    },
                        width: 45,
                        radius: BorderRadius.circular(40),
                        height: 4.5,
                        isColor: true,
                        clr: MyColors.primary),
                  ),
                  SizedBox(height: 1.h),
                ],
              ),
            )),
      ),
    );
  }
}
