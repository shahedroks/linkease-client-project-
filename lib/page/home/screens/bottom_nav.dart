import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/page/auth/profile_detail.dart';
import 'package:traveler/page/home/chat/all_chat.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';
import 'package:traveler/page/home/home_page.dart';
import 'package:traveler/page/home/screens/matches_pages.dart';
import 'package:traveler/page/home/screens/notifications.dart';
import 'package:traveler/page/home/screens/profile_page.dart';
import 'package:traveler/page/home/screens/settings_page.dart';
import 'package:traveler/widgets/txt_widget.dart';

class BottomNav1 extends StatefulWidget {
  const BottomNav1({Key? key}) : super(key: key);

  @override
  State<BottomNav1> createState() => _BottomNav1State();
}

class _BottomNav1State extends State<BottomNav1> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<NavControllerT>(
        init: NavControllerT(),
        builder: (NavControllerT _) => Scaffold(
              backgroundColor: Colors.white,
              resizeToAvoidBottomInset: false,
              body: Stack(
                children: [
                  _.selectedIndex == 0
                      ? const HomePage()
                      : _.selectedIndex == 1
                          ? const MatchesPages()
                          : _.selectedIndex == 2
                              ? _.feed
                                  ? AllChats(0)
                                  : _.community
                                      ? AllChats(2)
                                      : AllChats(1)
                              : _.selectedIndex == 3
                                  ? const ProfilePage()
                                  : const NotificationsScreen()
                ],
              ),
              bottomNavigationBar: _.isVisible
                  ? Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        Container(
                          height: 9.5.h,
                          decoration: BoxDecoration(
                            color: MyColors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                spreadRadius: 1,
                                blurRadius: 50,
                                offset: const Offset(
                                    0, -3), // changes position of shadow
                              ),
                            ],
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(40),
                              topRight: Radius.circular(40),
                            ),
                          ),
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 26.0, vertical: 10),
                              child: Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      _.onItemTapped(0);
                                      Get.find<MyDrawerController>().active = 0;
                                      Get.find<MyDrawerController>().update();
                                    },
                                    child: Column(
                                      children: [
                                        const Spacer(),
                                        Image.asset(
                                          "assets/icons/n1.png",
                                          height: 2.5.h,
                                          color: _.selectedIndex == 0
                                              ? MyColors.primary1
                                              : MyColors.primary,
                                        ),
                                        const Spacer(),
                                        SizedBox(
                                          height: 0.3.h,
                                          width: 15.w,
                                          child: Divider(
                                            color: _.selectedIndex == 0
                                                ? MyColors.primary1
                                                : Colors.transparent,
                                            thickness: 3,
                                          ),
                                        ),
                                        const Spacer(),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  InkWell(
                                    onTap: () {
                                      _.onItemTapped(1);
                                      Get.find<MyDrawerController>().active = 0;
                                      Get.find<MyDrawerController>().update();
                                    },
                                    child: Column(
                                      children: [
                                        const Spacer(),
                                        Image.asset("assets/icons/n2.png",
                                            height: 2.5.h,
                                            color: _.selectedIndex == 1
                                                ? MyColors.primary1
                                                : MyColors.primary),
                                        const Spacer(),
                                        SizedBox(
                                          height: 0.3.h,
                                          width: 15.w,
                                          child: Divider(
                                            color: _.selectedIndex == 1
                                                ? MyColors.primary1
                                                : Colors.transparent,
                                            thickness: 3,
                                          ),
                                        ),
                                        const Spacer(),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  InkWell(
                                    onTap: () {
                                      _.feed = true;
                                      setState(() {});
                                      _.onItemTapped(2);

                                      Get.find<MyDrawerController>().active = 0;
                                      Get.find<MyDrawerController>().update();
                                    },
                                    child: Column(
                                      children: [
                                        const Spacer(),
                                        Stack(
                                          children: [
                                            Image.asset("assets/icons/n3.png",
                                                height: 2.5.h,
                                                color: _.selectedIndex == 2
                                                    ? MyColors.primary1
                                                    : MyColors.primary),
                                            Positioned.fill(
                                                // right: 3.3.w,
                                                // top: .2.h,
                                                child: Align(
                                                    alignment:
                                                        Alignment.topRight,
                                                    child: StreamBuilder(
                                                      stream: FirebaseFirestore
                                                          .instance
                                                          .collection('users')
                                                          .doc(currentUser.id)
                                                          .collection('chat')
                                                          .where('isRead',
                                                              isEqualTo: false)
                                                          .snapshots(),
                                                      builder: (context,
                                                          AsyncSnapshot
                                                              snapshot) {
                                                        if (!snapshot.hasData) {
                                                          return SizedBox(
                                                              height: .5.h,
                                                              width: .5.h,
                                                              child: const CircularProgressIndicator(
                                                                  strokeWidth:
                                                                      2,
                                                                  color: Colors
                                                                      .black));
                                                        }
                                                        List temp =
                                                            snapshot.data.docs;
                                                        if (temp.isEmpty) {
                                                          return Container();
                                                        }
                                                        return CircleAvatar(
                                                          radius: .3.h,
                                                          backgroundColor:
                                                              Colors.red,
                                                        );
                                                      },
                                                    )))
                                          ],
                                        ),
                                        const Spacer(),
                                        SizedBox(
                                          height: 0.3.h,
                                          width: 15.w,
                                          child: Divider(
                                            color: _.selectedIndex == 2
                                                ? MyColors.primary1
                                                : Colors.transparent,
                                            thickness: 3,
                                          ),
                                        ),
                                        const Spacer(),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  InkWell(
                                    onTap: () {
                                      _.onItemTapped(3);
                                      Get.find<MyDrawerController>().active = 0;
                                      Get.find<MyDrawerController>().update();
                                    },
                                    child: Column(
                                      children: [
                                        const Spacer(),
                                        Image.asset("assets/icons/n4.png",
                                            height: 2.5.h,
                                            color: _.selectedIndex == 3
                                                ? MyColors.primary1
                                                : MyColors.primary),
                                        const Spacer(),
                                        SizedBox(
                                          height: 0.3.h,
                                          width: 15.w,
                                          child: Divider(
                                            color: _.selectedIndex == 3
                                                ? MyColors.primary1
                                                : Colors.transparent,
                                            thickness: 3,
                                          ),
                                        ),
                                        const Spacer(),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  InkWell(
                                    onTap: () {
                                      _.onItemTapped(4);
                                      Get.find<MyDrawerController>().active = 0;
                                      Get.find<MyDrawerController>().update();
                                    },
                                    child: Column(
                                      children: [
                                        const Spacer(),
                                        Stack(
                                          children: [
                                            Image.asset("assets/icons/bell.png",
                                                height: 2.5.h,
                                                color: _.selectedIndex == 4
                                                    ? MyColors.primary1
                                                    : MyColors.primary),
                                            Positioned.fill(
                                                // right: 3.3.w,
                                                // top: .2.h,
                                                child: Align(
                                                    alignment:
                                                        Alignment.topRight,
                                                    child: StreamBuilder(
                                                      stream: FirebaseFirestore
                                                          .instance
                                                          .collection(
                                                              'notifications')
                                                          .where('receiverId',
                                                              isEqualTo:
                                                                  currentUser
                                                                      .id)
                                                          .where('read',
                                                              isEqualTo: false)
                                                          .snapshots(),
                                                      builder: (context,
                                                          AsyncSnapshot
                                                              snapshot) {
                                                        if (!snapshot.hasData) {
                                                          return SizedBox(
                                                              height: .5.h,
                                                              width: .5.h,
                                                              child: const CircularProgressIndicator(
                                                                  strokeWidth:
                                                                      2,
                                                                  color: Colors
                                                                      .black));
                                                        }
                                                        List temp =
                                                            snapshot.data.docs;
                                                        if (temp.isEmpty) {
                                                          return Container();
                                                        }
                                                        return CircleAvatar(
                                                          radius: .3.h,
                                                          backgroundColor:
                                                              Colors.red,
                                                        );
                                                      },
                                                      // Positioned.fill(
                                                      //   child: Align(
                                                      // alignment: Alignment.topRight,
                                                      // child: CircleAvatar(
                                                      //       radius: 0.3.h,
                                                      //       backgroundColor:
                                                      //           _.selectedIndex == 4
                                                      //               ? MyColors.primary
                                                      //               : MyColors.primary1),
                                                    )))
                                          ],
                                        ),
                                        const Spacer(),
                                        SizedBox(
                                          height: 0.3.h,
                                          width: 15.w,
                                          child: Divider(
                                            color: _.selectedIndex == 4
                                                ? MyColors.primary1
                                                : Colors.transparent,
                                            thickness: 3,
                                          ),
                                        ),
                                        const Spacer(),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  : const SizedBox(),
            ));
  }
}

class NavControllerT extends GetxController {
  int selectedIndex = 0;
  bool isVisible = true;
  bool community = true;
  bool feed = true;

  void onItemTapped(int index) {
    selectedIndex = index;
    update();
  }
}
