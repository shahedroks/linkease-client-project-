import 'dart:async';
import 'dart:developer';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/page/auth/change_password.dart';
import 'package:traveler/page/auth/login_page.dart';
import 'package:traveler/page/home/screens/bottom_nav.dart';
import 'package:traveler/page/home/home_page.dart';
import 'package:traveler/page/home/screens/notifications.dart';
import 'package:traveler/page/home/screens/settings_page.dart';
import 'package:traveler/page/home/screens/subscription_page.dart';
import 'package:traveler/services/authServices.dart';
import 'package:traveler/widgets/txt_widget.dart';

List titles = [
  "Explore",
  "Matches",
  "Feed",
  "Chat",
  "Groups",
  "Profile",
  "Membership",
  "Settings",

  // "Setting",
];

List images = [
  "assets/icons/n1.png",
  "assets/icons/d3.png",
  "assets/icons/d4.png",
  "assets/icons/d1.png",
  "assets/icons/d3.png",
  "assets/icons/n4.png",
  "assets/icons/d2.png",
  "assets/icons/d6.png",
];

class HomeDrawer extends StatefulWidget {
  const HomeDrawer({Key? key}) : super(key: key);

  @override
  State<HomeDrawer> createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  int currentIndex = -1;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyDrawerController>(
      init: MyDrawerController(),
      builder: (MyDrawerController _) => GestureDetector(
        onTap: () {
          _.closeDrawer();
        },
        child: Scaffold(
            resizeToAvoidBottomInset: false,
            backgroundColor: MyColors.primary,
            body: Builder(builder: (context) {
              return Stack(children: [
                ZoomDrawer(
                    disableDragGesture: true,
                    controller: _.zoomDrawerController,
                    menuScreen: DrawerScreen(setIndex: (index) {
                      setState(() {
                        currentIndex = index;
                        _.open = false;
                      });
                    }),
                    mainScreen: Builder(builder: (context) {
                      return const BottomNav1();
                    }),
                    borderRadius: 30,
                    // style: DrawerStyle.style2,
                    showShadow: true,
                    angle: -10,
                    slideWidth: 290,
                    shadowLayer1Color: Colors.transparent,
                    shadowLayer2Color: Colors.grey.shade100,

                    // slideHeight: 0,
                    menuBackgroundColor: Colors.transparent),
                _.open
                    ? Positioned.fill(
                        child: SafeArea(
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24.0),
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(children: [
                                        InkWell(
                                            onTap: () {
                                              _.closeDrawer();
                                            },
                                            child: Icon(
                                              Remix.close_fill,
                                              size: 3.h,
                                              color: MyColors.white,
                                            )),
                                      ]),
                                      SizedBox(height: 3.h),
                                      Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12.0),
                                          child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Stack(
                                                  children: [
                                                    currentUser.profileImage ==
                                                            ""
                                                        ? CircleAvatar(
                                                            radius: 4.h,
                                                            backgroundColor:
                                                                MyColors
                                                                    .primary,
                                                            child: CircleAvatar(
                                                              radius: 3.8.h,
                                                              backgroundColor:
                                                                  Colors.white,
                                                              child: Icon(
                                                                Icons.person,
                                                                color: MyColors
                                                                    .primary,
                                                                size: 6.h,
                                                              ),
                                                            ),
                                                          )
                                                        : ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        100),
                                                            child:
                                                                FancyShimmerImage(
                                                              imageUrl: currentUser
                                                                  .profileImage,
                                                              height: 8.h,
                                                              width: 8.h,
                                                              boxFit:
                                                                  BoxFit.cover,
                                                            ),
                                                          ),
                                                  ],
                                                ),
                                                SizedBox(height: 2.h),
                                                text_widget("Hey, 👋",
                                                    color: Colors.white,
                                                    fontWeight:
                                                        FontWeight.w600),
                                                SizedBox(height: 1.h),
                                                text_widget(currentUser.name,
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w400)
                                              ]))
                                    ]))))
                    : const SizedBox(),
                _.open
                    ? Positioned.fill(
                        child: Align(
                        alignment: Alignment.bottomLeft,
                        child: SafeArea(
                            bottom: false,
                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  InkWell(
                                    onTap: () async {
                                      Get.find<MyDrawerController>()
                                          .closeDrawer();
                                      await Get.find<AuthServices>().logOut();
                                      Get.offAll(const LoginPage());
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 30.0, vertical: 10),
                                      margin: const EdgeInsets.all(14.0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(80),
                                        color: MyColors.white,
                                      ),
                                      child: text_widget("Log Out",
                                          color: MyColors.primary,
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  // Padding(
                                  //   padding: const EdgeInsets.all(15.0),
                                  //   child: InkWell(
                                  //       onTap: () {
                                  //         Get.to(LoginPage());
                                  //       },
                                  //       child: Image.asset(
                                  //         "assets/icons/out1.png",
                                  //         height: 4.h,
                                  //         color: MyColors.primary,
                                  //       )),
                                  // ),
                                ],
                              ),
                            )),
                      ))
                    : const SizedBox()
              ]);
            })),
      ),
    );
  }
}

class DrawerScreen extends StatefulWidget {
  final ValueSetter setIndex;
  const DrawerScreen({Key? key, required this.setIndex}) : super(key: key);

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  List pages = [
    const HomePage(),
    const HomePage(),
    const NotificationsScreen(),
    const ChangePassword(),
    const ChangePassword(),
    const ChangePassword(),
    const HomePage(),
    const HomePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyDrawerController>(
        init: MyDrawerController(),
        builder: (MyDrawerController _) => Scaffold(
            backgroundColor: Colors.transparent,
            body: Stack(children: [
              Positioned.fill(
                  child: Align(
                      alignment: Alignment.bottomCenter,
                      child: SizedBox(
                          height: 74.h,
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Center(
                                        child: SizedBox(
                                            width: 43.w,
                                            child: ListView.builder(
                                                // padding: EdgeInsets.zero,
                                                itemCount: titles.length,
                                                itemBuilder: (context, index) =>
                                                    InkWell(
                                                        onTap: () {
                                                          setState(() {
                                                            setState(() {
                                                              _.active = index;
                                                            });

                                                            _.update();
                                                            log(_.active
                                                                .toString());
                                                            Get.find<NavControllerT>()
                                                                    .community =
                                                                false;
                                                            Get.find<
                                                                    NavControllerT>()
                                                                .feed = false;

                                                            _.closeDrawer();
                                                            if (index == 0) {
                                                              Get.find<NavControllerT>()
                                                                      .community =
                                                                  false;
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .feed = false;

                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .selectedIndex = 0;
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .update();
                                                            } else if (index ==
                                                                1) {
                                                              Get.find<NavControllerT>()
                                                                      .community =
                                                                  false;
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .feed = false;

                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .selectedIndex = 1;
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .update();
                                                            } else if (index ==
                                                                2) {
                                                              Get.find<NavControllerT>()
                                                                      .community =
                                                                  false;
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .feed = true;

                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .selectedIndex = 2;
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .update();
                                                            } else if (index ==
                                                                3) {
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .selectedIndex = 2;
                                                              Get.find<NavControllerT>()
                                                                      .community =
                                                                  false;
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .feed = false;

                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .update();
                                                            } else if (index ==
                                                                4) {
                                                              Get.find<NavControllerT>()
                                                                      .community =
                                                                  true;

                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .feed = false;

                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .selectedIndex = 2;
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .update();
                                                            } else if (index ==
                                                                5) {
                                                              Get.find<NavControllerT>()
                                                                      .community =
                                                                  false;
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .feed = false;

                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .selectedIndex = 3;
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .update();
                                                            } else if (index ==
                                                                6) {
                                                              Get.find<NavControllerT>()
                                                                      .community =
                                                                  false;
                                                              Get.find<
                                                                      NavControllerT>()
                                                                  .feed = false;

                                                              Get.to(
                                                                  const SubscriptionPage());
                                                            } else if (index ==
                                                                7) {
                                                              Get.find<NavControllerT>()
                                                                      .community =
                                                                  false;

                                                              Get.to(
                                                                  const SettingsPage());
                                                            }
                                                            ZoomDrawer.of(
                                                                    context)!
                                                                .close();
                                                            _.closeDrawer();
                                                          });
                                                        },
                                                        child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    vertical:
                                                                        6.0),
                                                            child: Container(
                                                                height: 4.5.h,
                                                                decoration: BoxDecoration(
                                                                    color: _.active ==
                                                                            index
                                                                        ? MyColors
                                                                            .white
                                                                        : Colors
                                                                            .transparent,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            30)),
                                                                child: Row(
                                                                    children: [
                                                                      SizedBox(
                                                                          width:
                                                                              4.w),
                                                                      Image
                                                                          .asset(
                                                                        images[
                                                                            index],
                                                                        height:
                                                                            2.h,
                                                                        color: _.active ==
                                                                                index
                                                                            ? MyColors.primary
                                                                            : MyColors.white,
                                                                      ),
                                                                      SizedBox(
                                                                          width:
                                                                              4.w),
                                                                      Text(
                                                                          titles[
                                                                              index],
                                                                          style: GoogleFonts.plusJakartaSans(
                                                                              color: _.active == index ? MyColors.primary : MyColors.white,
                                                                              fontSize: 14.sp,
                                                                              fontWeight: _.active == index ? FontWeight.w600 : FontWeight.w500)),
                                                                      index == 3
                                                                          ? SizedBox(
                                                                              width: 3.w)
                                                                          : const SizedBox(),
                                                                      index == 3
                                                                          ? const SizedBox()
                                                                          //  CircleAvatar(
                                                                          //     radius: 1.1.h,
                                                                          //     backgroundColor: _.active == index ? MyColors.primary : Colors.white,
                                                                          //     child: text_widget("3", color: _.active == index ? Colors.white : MyColors.primary, fontSize: 13.sp),
                                                                          //   )
                                                                          : const SizedBox(),
                                                                    ]))))))))
                              ]))))
            ])));
  }
}

class MyDrawerController extends GetxController {
  @override
  final zoomDrawerController = ZoomDrawerController();
  bool open = false;
  MyDrawerController() {
    active = 0;
  }
  void toggleDrawer() {
    print("Toggle drawer");
    Timer(const Duration(microseconds: 30), () {
      open = true;

      update();
    });
    zoomDrawerController.toggle?.call();
    update();
  }

  int active = 0;

  void closeDrawer() {
    print("Close drawer");
    Timer(const Duration(microseconds: 800), () {
      open = false;

      update();
    });
    zoomDrawerController.close?.call();
    update();
  }
}
