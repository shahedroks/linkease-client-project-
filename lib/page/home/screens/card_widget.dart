import 'dart:developer';

import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/home/screens/bottom_nav.dart';
import 'package:traveler/page/home/chat/chat_page.dart';
import 'package:traveler/page/home/screens/profile_page.dart';
import 'package:traveler/page/home/screens/view_card.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_widget.dart';

class ExampleCard extends StatefulWidget {
  final UserModel candidate;

  const ExampleCard({
    Key? key,
    required this.candidate,
  }) : super(key: key);

  @override
  State<ExampleCard> createState() => _ExampleCardState();
}

class _ExampleCardState extends State<ExampleCard> {
  PageController controller = PageController();
  int selectPage = 0;
  // int pages = 4;
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          // color: CupertinoColors.white,
        ),
        alignment: Alignment.center,
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(30)),
          child: Stack(
            children: [
              SizedBox(
                height: 70.h,
                child: PageView.builder(
                    controller: controller,
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.candidate.images.length + 1,
                    onPageChanged: (value) {
                      setState(() {
                        selectPage = value;
                      });
                    },
                    itemBuilder: (context, index) {
                      return ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: FancyShimmerImage(
                            imageUrl: widget.candidate.images.length == index
                                ? widget.candidate.profileImage
                                : widget.candidate.images[index],
                            boxFit: BoxFit.cover,
                            width: Get.width,
                            height: Get.height,
                          ));
                    }),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: LinearGradient(
                      colors: [
                        MyColors.primary,
                        // MyColors.primary.withOpacity(0.8),
                        MyColors.primary.withOpacity(0.6),
                        Colors.white.withOpacity(0.02),
                        Colors.white.withOpacity(0.02),
                        Colors.white.withOpacity(0.01),
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 0.0, vertical: 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Row(
                        children: [
                          onPress(
                            ontap: () {
                              if (selectPage > 0) {
                                selectPage--;
                                controller.animateToPage(
                                  selectPage,
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.linear,
                                );
                              }
                            },
                            child: CircleAvatar(
                              radius: 1.6.h,
                              backgroundColor: MyColors.primary1,
                              child: const Icon(
                                Remix.arrow_left_s_line,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const Spacer(),
                          onPress(
                            ontap: () {
                              if (selectPage <
                                  widget.candidate.images.length + 1 - 1) {
                                selectPage++;
                                controller.animateToPage(
                                  selectPage,
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.linear,
                                );
                              }
                            },
                            child: CircleAvatar(
                              radius: 1.6.h,
                              backgroundColor: MyColors.primary1,
                              child: const Icon(
                                Remix.arrow_right_s_line,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Spacer(),
                    Row(
                      children: [
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                text_widget(
                                  widget.candidate.name,
                                  color: Colors.white,
                                  fontSize: 21.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(width: 5.w),
                                // Image.asset(
                                //   "assets/icons/fav.png",
                                //   height: 4.3.h,
                                // ),
                              ],
                            ),
                            SizedBox(height: 2.5.h),
                            SizedBox(
                              width: 80.w,
                              child: Wrap(
                                alignment: WrapAlignment.start,
                                // runAlignment: WrapAlignment.center,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5.0, horizontal: 3),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: MyColors.primary1,
                                          borderRadius:
                                              BorderRadius.circular(40)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14.0, vertical: 6),
                                        child: text_widget(
                                          "${widget.candidate.age} years",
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
                                      decoration: BoxDecoration(
                                          color: const Color(0xffF8F8F8),
                                          borderRadius:
                                              BorderRadius.circular(40)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14.0, vertical: 6),
                                        child: text_widget(
                                          currentUser.countryName,
                                          fontSize: 13.sp,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 1.w),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5.0, horizontal: 3),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: const Color(0xffF8F8F8),
                                          borderRadius:
                                              BorderRadius.circular(40)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14.0, vertical: 6),
                                        child: text_widget(
                                          currentUser.languages[0],
                                          fontSize: 13.sp,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  // SizedBox(width: 1.w),
                                  // Padding(
                                  //   padding: const EdgeInsets.symmetric(
                                  //       vertical: 5.0, horizontal: 3),
                                  //   child: Container(
                                  //     decoration: BoxDecoration(
                                  //         color: Colors.white.withOpacity(0.60),
                                  //         borderRadius:
                                  //             BorderRadius.circular(40)),
                                  //     child: Padding(
                                  //       padding: const EdgeInsets.symmetric(
                                  //           horizontal: 14.0, vertical: 6),
                                  //       child: text_widget(
                                  //         "14 KM",
                                  //         fontSize: 12.sp,
                                  //         color: Colors.black,
                                  //       ),
                                  //     ),
                                  //   ),
                                  // ),
                                  SizedBox(width: 1.w),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5.0, horizontal: 3),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: const Color(0xffF8F8F8),
                                          borderRadius:
                                              BorderRadius.circular(40)),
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
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5.0, horizontal: 3),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: const Color(0xffF8F8F8),
                                          borderRadius:
                                              BorderRadius.circular(40)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14.0, vertical: 6),
                                        child: text_widget(
                                          currentUser.travelerKinds[0],
                                          fontSize: 13.sp,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                      ],
                    ),
                    SizedBox(height: 2.5.h),
                    SmoothPageIndicator(
                      controller: controller,
                      count: widget.candidate.images.length +
                          1, // Handle empty list
                      axisDirection: Axis.horizontal,
                      effect: WormEffect(
                        dotColor: Colors.white.withOpacity(0.3),
                        activeDotColor: MyColors.white,
                        dotHeight: 1.h,
                        dotWidth: 1.h,
                      ),
                    ),
                    SizedBox(height: 2.5.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        onPress(
                          ontap: () {
                            Get.to(UserChatPage(
                              widget.candidate,
                            ));
                          },
                          child: Image.asset(
                            "assets/icons/s1.png",
                            height: 5.h,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        onPress(
                          ontap: () {
                            Get.find<NavControllerT>().selectedIndex = 0;
                            Get.find<NavControllerT>().update();
                          },
                          child: Image.asset(
                            "assets/icons/s2.png",
                            height: 5.h,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Image.asset(
                          "assets/icons/p4.png",
                          height: 5.h,
                        ),
                      ],
                    ),
                    SizedBox(height: 2.5.h),
                    onPress(
                        ontap: () {
                          if (widget.candidate.id != currentUser.id) {
                            Get.to(ViewCard(user: widget.candidate));
                          } else {
                            Get.to(const ProfilePage(
                              isBack: true,
                            ));
                          }
                        },
                        child: Image.asset(
                          "assets/icons/vp1.png",
                          height: 3.h,
                        )),
                    SizedBox(height: 2.5.h),
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}
