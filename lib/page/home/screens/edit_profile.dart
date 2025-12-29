import 'dart:io';

import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/controller/profile.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/home/chat/chat_page.dart';
import 'package:traveler/page/home/screens/account_linked.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/pop.dart';
import 'package:traveler/widgets/txt_widget.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({Key? key}) : super(key: key);

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  PageController controller = PageController();
  int selectPage = 0;
  int current = 0;
  int sort = 0;

  List<String> getAlphabet() {
    return List<String>.generate(
        26, (index) => String.fromCharCode(index + 65));
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getAlphabet();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
        init: ProfileController(),
        builder: (ProfileController _) => Scaffold(
              backgroundColor: Colors.white,
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Column(
                          children: [
                            SizedBox(height: 6.h),
                            SizedBox(
                              height: 45.h,
                              child: PageView.builder(
                                  controller: controller,
                                  itemCount: currentUser.images.length + 1,
                                  onPageChanged: (value) {
                                    setState(() {
                                      selectPage = value;
                                    });
                                  },
                                  itemBuilder: (context, index) {
                                    return ClipRRect(
                                        borderRadius: BorderRadius.circular(30),
                                        child: FancyShimmerImage(
                                          imageUrl: (index ==
                                                  currentUser.images.length)
                                              ? currentUser.profileImage
                                              : currentUser.images[index],
                                          boxFit: BoxFit.cover,
                                        ));
                                  }),
                            ),
                          ],
                        ),
                        Positioned.fill(
                            bottom: 3.h,
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: SmoothPageIndicator(
                                controller: controller,
                                count: currentUser.images.length + 1,
                                axisDirection: Axis.horizontal,
                                effect: WormEffect(
                                    dotColor: Colors.white.withOpacity(0.3),
                                    activeDotColor: MyColors.white,
                                    dotHeight: 1.h,
                                    dotWidth: 1.h),
                              ),
                            )),
                        Positioned(
                            bottom: 3.h,
                            right: 4.w,
                            child: InkWell(
                              onTap: () async {
                                await showImageUpdateDialog(context);
                                currentUser = await Get.put(FirestoreServices())
                                    .getUser(currentUser.id) as UserModel;
                                setState(() {});
                              },
                              child: Image.asset(
                                "assets/icons/edit.png",
                                height: 4.h,
                              ),
                            )),
                        Container(
                          height: 13.h,
                          decoration: BoxDecoration(
                              color: MyColors.white,
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(40),
                                bottomRight: Radius.circular(40),
                              )),
                          child: SafeArea(
                            bottom: false,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 22.0),
                              child: Row(
                                children: [
                                  onPress(
                                      ontap: () {
                                        Get.back();
                                      },
                                      child: Image.asset(
                                        "assets/icons/back.png",
                                        height: 2.h,
                                      )),
                                  const Spacer(),
                                  text_widget(
                                    "Edit Profile",
                                    fontSize: 18.sp,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 3.h),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //  SizedBox(height: 3.h),
                          info(),

                          SizedBox(height: 13.h),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ));
  }

  Future<void> showImageUpdateDialog(BuildContext context) async {
    await showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.grey.withOpacity(0.6),
      builder: (context) => StatefulBuilder(
        builder: (context, setState1) {
          int maxImages = 5; // Maximum images allowed
          int remainingBoxCount = maxImages - currentUser.images.length;

          return Dialog(
            backgroundColor: Colors.white,
            insetPadding: const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      const Spacer(),
                      const Text(
                        "Update Pictures",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                          icon:
                              const Icon(Remix.close_fill, color: Colors.black),
                          onPressed: () {
                            Navigator.pop(context);
                          }),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 180,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        // Display current images with delete button
                        ...currentUser.images.asMap().entries.map((entry) {
                          int index = entry.key;
                          String imageUrl = entry.value;
                          return Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: FancyShimmerImage(
                                    imageUrl: imageUrl,
                                    height: 180,
                                    width: 180,
                                    boxFit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: 4,
                                  right: 4,
                                  child: GestureDetector(
                                    onTap: () {
                                      if (index >= 0 &&
                                          index < currentUser.images.length) {
                                        setState1(() {
                                          currentUser.images.removeAt(index);
                                        });
                                      }
                                    },
                                    child: const CircleAvatar(
                                      backgroundColor: Colors.red,
                                      radius: 12,
                                      child: Icon(Icons.close,
                                          color: Colors.white, size: 16),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        // Add new image button
                        if (remainingBoxCount > 0)
                          GestureDetector(
                            onTap: () async {
                              final ImagePicker picker = ImagePicker();
                              List<XFile>? images =
                                  await picker.pickMultiImage();
                              if (images.isNotEmpty) {
                                EasyLoading.show(
                                    maskType: EasyLoadingMaskType.black);
                                List<String> newImages = [];
                                for (XFile imageFile in images) {
                                  File image = File(imageFile.path);
                                  if (image.existsSync()) {
                                    String imageUrl = await uploadPic(image);
                                    if (imageUrl.isNotEmpty) {
                                      newImages.add(imageUrl);
                                    }
                                  }
                                }
                                if (newImages.isNotEmpty) {
                                  setState1(() async {
                                    currentUser.images.addAll(newImages);
                                  });
                                }
                                EasyLoading.dismiss();
                              }
                            },
                            child: Container(
                              height: 180,
                              width: 180,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey),
                              ),
                              child: const Center(
                                child: Icon(Icons.add,
                                    size: 40, color: Colors.grey),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Center(
                    child: gradientButton("Save",
                        font: 16, txtColor: MyColors.white, ontap: () async {
                      await Get.find<FirestoreServices>()
                          .updateUser(currentUser);
                      Get.back();
                    },
                        width: 80,
                        radius: BorderRadius.circular(40),
                        height: 4.5,
                        isColor: true,
                        clr: MyColors.primary),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget info() {
    final totalImageCount = currentUser.images.length;
    final remainingBoxCount = 10 - totalImageCount;
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                text_widget(
                  currentUser.name,
                  fontSize: 21.sp,
                  fontWeight: FontWeight.w600,
                ),
                const Spacer(),
                InkWell(
                  onTap: () async {
                    showDialog(
                        useSafeArea: false,
                        context: context,
                        barrierDismissible: true,
                        barrierColor: Colors.grey.withOpacity(0.6),
                        builder: (context) => const UpdateNameStatus());
                  },
                  child: Image.asset("assets/icons/ep1.png",
                      color: MyColors.primary1, height: 2.4.h),
                )
              ],
            ),
            SizedBox(height: 2.h),
            Wrap(
              alignment: WrapAlignment.start,
              runAlignment: WrapAlignment.center,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5.0, horizontal: 3),
                  child: Container(
                    decoration: BoxDecoration(
                        color: MyColors.primary1,
                        borderRadius: BorderRadius.circular(40)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14.0, vertical: 6),
                      child: text_widget(
                        "${currentUser.age} years",
                        fontSize: 13.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 1.w),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5.0, horizontal: 3),
                  child: Container(
                    decoration: BoxDecoration(
                        color: const Color(0xffF8F8F8),
                        borderRadius: BorderRadius.circular(40)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14.0, vertical: 6),
                      child: text_widget(
                        currentUser.interests[0],
                        fontSize: 13.sp,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 1.w),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5.0, horizontal: 3),
                  child: Container(
                    decoration: BoxDecoration(
                        color: MyColors.primary,
                        borderRadius: BorderRadius.circular(40)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14.0, vertical: 6),
                      child: text_widget(
                        currentUser.countryName,
                        fontSize: 13.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 1.w),
                Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 5.0, horizontal: 3),
                    child: Container(
                      clipBehavior: Clip.none,
                      padding: const EdgeInsets.all(0),
                      decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xffEBEBEB),
                          ),
                          borderRadius: BorderRadius.circular(40)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14.0, vertical: 5),
                        child: text_widget(
                          currentUser.languages[0],
                          fontSize: 13.sp,
                          color: Colors.black,
                        ),
                      ),
                    )),
              ],
            ),
            SizedBox(height: 1.h),
            const Divider(
              color: Color(0xffE7E7E7),
            ),
            SizedBox(height: 1.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: text_widget('Update your timeline status:',
                      fontSize: 15.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w500),
                ),
                SizedBox(width: 3.w),
                onPress(
                    ontap: () {
                      showDialog(
                          useSafeArea: false,
                          context: context,
                          barrierDismissible: true,
                          barrierColor: Colors.grey.withOpacity(0.6),
                          builder: (context) => const UpdateStatus());
                    },
                    child: Image.asset("assets/icons/ep1.png",
                        color: MyColors.primary1, height: 2.4.h))
              ],
            ),
            SizedBox(height: 3.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: text_widget(currentUser.bio,
                      fontSize: 15.sp,
                      color: const Color(0xff646262),
                      fontWeight: FontWeight.w400),
                ),
                SizedBox(width: 3.w),
                onPress(
                    ontap: () {
                      showDialog(
                          useSafeArea: false,
                          context: context,
                          barrierDismissible: true,
                          barrierColor: Colors.grey.withOpacity(0.6),
                          builder: (context) => const WriteBio());
                    },
                    child: Image.asset("assets/icons/ep1.png",
                        color: MyColors.primary1, height: 2.4.h))
              ],
            ),
            SizedBox(height: 3.h),
            Row(
              children: [
                Image.asset("assets/icons/fb1.png", height: 2.7.h),
                SizedBox(width: 7.w),
                Image.asset("assets/icons/insta.png", height: 2.5.h),
                SizedBox(width: 7.w),
                Image.asset("assets/icons/xx.png", height: 2.5.h),
                const Spacer(),
                onPress(
                    ontap: () {
                      Get.to(const AccountLinked());
                    },
                    child: Image.asset("assets/icons/ep1.png",
                        color: MyColors.primary1, height: 2.4.h))
              ],
            ),
            SizedBox(height: 3.h),
            Row(
              children: [
                text_widget("Interests: ",
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w400),
                const Spacer(),
                onPress(
                    ontap: () async {
                      await showDialog(
                          useSafeArea: false,
                          context: context,
                          barrierDismissible: true,
                          barrierColor: Colors.grey.withOpacity(0.6),
                          builder: (context) => UpdateList(
                                  list: const [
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
                                  ],
                                  mainList: currentUser.interests,
                                  title: 'Interests:'));
                      setState(() {});
                    },
                    child: Image.asset(
                      "assets/icons/ep1.png",
                      color: MyColors.primary1,
                      height: 2.4.h,
                    ))
              ],
            ),
            SizedBox(height: 1.h),
            Wrap(
              spacing: 2.w, // Space between items
              runSpacing: 1.5.h, // Space between rows
              children: currentUser.interests.map((interest) {
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xff939393),
                    ),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18.0, vertical: 6),
                    child: text_widget(
                      interest, // Use the interest from the list
                      fontSize: 14.sp,
                      color: Colors.black,
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 3.h),
            Row(
              children: [
                text_widget("Kind of traveler i am: ",
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w400),
                const Spacer(),
                onPress(
                    ontap: () async {
                      await showDialog(
                          useSafeArea: false,
                          context: context,
                          barrierDismissible: true,
                          barrierColor: Colors.grey.withOpacity(0.6),
                          builder: (context) => UpdateList(
                                list: const [
                                  "Sailor",
                                  "Backpacker",
                                  "Traveling Family",
                                  "Solo-Traveler",
                                  "Camper",
                                  "Digital Nomad",
                                  "Traveling couple",
                                ],
                                mainList: currentUser.travelerKinds,
                                title: 'Traveler Kinds:',
                              ));
                      setState(() {});
                    },
                    child: Image.asset(
                      "assets/icons/ep1.png",
                      color: MyColors.primary1,
                      height: 2.4.h,
                    ))
              ],
            ),

            SizedBox(height: 1.h),
            Wrap(
              spacing: 2.w, // Space between items
              runSpacing: 1.5.h, // Space between rows
              children: currentUser.travelerKinds.map((interest) {
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xff939393),
                    ),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18.0, vertical: 6),
                    child: text_widget(
                      interest, // Use the interest from the list
                      fontSize: 14.sp,
                      color: Colors.black,
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 3.h),
            Row(
              children: [
                text_widget("Preffered Accomodation:",
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w400),
                const Spacer(),
                onPress(
                    ontap: () async {
                      await showDialog(
                          useSafeArea: false,
                          context: context,
                          barrierDismissible: true,
                          barrierColor: Colors.grey.withOpacity(0.6),
                          builder: (context) => UpdateList(
                                list: const [
                                  "Hotels",
                                  "Hostels",
                                  "Luxury Resorts",
                                  "Camping/Outdoor",
                                  "Vacation Rentals (Airbnb, etc.)",
                                  "Couchsurfing",
                                  "Boutique Hotels",
                                  "Doesn't Matter / I'm Open to Anything",
                                ],
                                mainList: currentUser.preferedAccomodations,
                                title: 'Preffered Accomodation:',
                              ));
                      setState(() {});
                    },
                    child: Image.asset(
                      "assets/icons/ep1.png",
                      color: MyColors.primary1,
                      height: 2.4.h,
                    ))
              ],
            ),

            SizedBox(height: 1.h),
            Wrap(
              spacing: 2.w, // Space between items
              runSpacing: 1.5.h, // Space between rows
              children: currentUser.preferedAccomodations.map((interest) {
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xff939393),
                    ),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18.0, vertical: 6),
                    child: text_widget(
                      interest, // Use the interest from the list
                      fontSize: 14.sp,
                      color: Colors.black,
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 3.h),
            Row(
              children: [
                text_widget("Languages:",
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w400),
                const Spacer(),
                onPress(
                    ontap: () async {
                      await showDialog(
                          useSafeArea: false,
                          context: context,
                          barrierDismissible: true,
                          barrierColor: Colors.grey.withOpacity(0.6),
                          builder: (context) => UpdateList(
                                list: const [
                                  "English",
                                  "German",
                                  "Spanish",
                                  "French",
                                  "Other",
                                ],
                                mainList: currentUser.languages,
                                title: 'Languages:',
                              ));
                      setState(() {});
                    },
                    child: Image.asset(
                      "assets/icons/ep1.png",
                      color: MyColors.primary1,
                      height: 2.4.h,
                    ))
              ],
            ),

            SizedBox(height: 1.h),
            Wrap(
              spacing: 2.w, // Space between items
              runSpacing: 1.5.h, // Space between rows
              children: currentUser.languages.map((interest) {
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xff939393),
                    ),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18.0, vertical: 6),
                    child: text_widget(
                      interest, // Use the interest from the list
                      fontSize: 14.sp,
                      color: Colors.black,
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 3.h),
            Row(
              children: [
                text_widget("Preferred Regions:",
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w400),
                const Spacer(),
                onPress(
                    ontap: () async {
                      await showDialog(
                          useSafeArea: false,
                          context: context,
                          barrierDismissible: true,
                          barrierColor: Colors.grey.withOpacity(0.6),
                          builder: (context) => UpdateList(
                                list: const [
                                  "North America",
                                  "Europe",
                                  "Asia",
                                  "South America",
                                  "Africa",
                                  "Oceania",
                                  "Middle East",
                                  "Remote Destinations",
                                ],
                                mainList: currentUser.preferedRegions,
                                title: 'Preferred Regions:',
                              ));
                      setState(() {});
                    },
                    child: Image.asset(
                      "assets/icons/ep1.png",
                      color: MyColors.primary1,
                      height: 2.4.h,
                    ))
              ],
            ),
            SizedBox(height: 1.h),
            Wrap(
              spacing: 2.w, // Space between items
              runSpacing: 1.5.h, // Space between rows
              children: currentUser.preferedRegions.map((interest) {
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xff939393),
                    ),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18.0, vertical: 6),
                    child: text_widget(
                      interest, // Use the interest from the list
                      fontSize: 14.sp,
                      color: Colors.black,
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 3.h),
            // Stack(
            //   children: [
            //     Image.asset("assets/icons/pp.png"),
            //     Positioned.fill(
            //         right: 3.w,
            //         bottom: 2.h,
            //         child: Align(
            //           alignment: Alignment.bottomRight,
            //           child: CircleAvatar(
            //             backgroundColor: MyColors.primary,
            //             radius: 1.5.h,
            //             child: Icon(
            //               Remix.add_line,
            //               color: Colors.white,
            //               size: 2.h,
            //             ),
            //           ),
            //         ))
            //   ],
            // ),
            SizedBox(height: 6.h),
            // Row(
            //   children: [
            //     Spacer(),
            //     Image.asset(
            //       "assets/icons/p1.png",
            //       height: 6.4.h,
            //     ),
            //     SizedBox(width: 5.w),
            //     Image.asset(
            //       "assets/icons/ch1.png",
            //       height: 6.4.h,
            //     ),
            //     SizedBox(width: 5.w),
            //     Image.asset(
            //       "assets/icons/save.png",
            //       height: 6.4.h,
            //     ),
            //     Spacer(),
            //   ],
            // ),
            SizedBox(height: 10.h),
          ],
        ));
  }

  Widget post() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color(0xffF3F3F3),
            borderRadius: BorderRadiusDirectional.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 1.5.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 2.h,
                      backgroundImage:
                          const AssetImage("assets/images/img.png"),
                    ),
                    SizedBox(width: 2.w),
                    text_widget("Jhon Doe",
                        fontSize: 14.sp, fontWeight: FontWeight.w600),
                  ],
                ),
              ),
              SizedBox(height: 1.5.h),
              Image.asset(
                "assets/images/ii.png",
                height: 17.h,
                fit: BoxFit.cover,
                width: Get.width,
              ),
              SizedBox(height: 1.5.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Row(
                  children: [
                    Icon(
                      Remix.heart_fill,
                      color: MyColors.primary,
                      size: 2.7.h,
                    ),
                    SizedBox(width: 1.4.w),
                    text_widget("21",
                        fontSize: 14.sp,
                        color: MyColors.primary,
                        fontWeight: FontWeight.w600),
                    SizedBox(width: 3.5.w),
                    Image.asset("assets/icons/chat.png", height: 2.2.h),
                    SizedBox(width: 1.4.w),
                    text_widget("21",
                        fontSize: 14.sp, fontWeight: FontWeight.w600),
                  ],
                ),
              ),
              SizedBox(height: 1.5.h),
            ],
          ),
        ),
        SizedBox(height: 3.h),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xffF3F3F3),
            borderRadius: BorderRadiusDirectional.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 1.5.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 2.h,
                      backgroundImage:
                          const AssetImage("assets/images/img.png"),
                    ),
                    SizedBox(width: 2.w),
                    text_widget("Jhon Doe",
                        fontSize: 14.sp, fontWeight: FontWeight.w600),
                  ],
                ),
              ),
              SizedBox(height: 1.5.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: text_widget(
                  "A dwarf who brings a standard along with him to measure his own size, take my word, is a dwarf in more articles.",
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 1.5.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Row(
                  children: [
                    Icon(
                      Remix.heart_fill,
                      color: MyColors.primary,
                      size: 2.7.h,
                    ),
                    SizedBox(width: 1.4.w),
                    text_widget("21",
                        fontSize: 14.sp,
                        color: MyColors.primary,
                        fontWeight: FontWeight.w600),
                    SizedBox(width: 3.5.w),
                    Image.asset("assets/icons/chat.png", height: 2.2.h),
                    SizedBox(width: 1.4.w),
                    text_widget("21",
                        fontSize: 14.sp, fontWeight: FontWeight.w600),
                  ],
                ),
              ),
              SizedBox(height: 1.5.h),
            ],
          ),
        ),
      ],
    );
  }
}
