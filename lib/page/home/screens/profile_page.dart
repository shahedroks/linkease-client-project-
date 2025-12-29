import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paginate_firestore/paginate_firestore.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/post.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/home/chat/all_chat.dart';
import 'package:traveler/page/home/chat/chat_widgets.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';
import 'package:traveler/page/home/screens/view_card.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfilePage extends StatefulWidget {
  final bool isBack;

  const ProfilePage({Key? key, this.isBack = false}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  PageController controller = PageController();
  int selectPage = 0;
  int current = 0;
  int sort = 0;
  StreamSubscription? _userSubscription;

  void startListeningToCurrentUser() {
    _userSubscription = FirebaseFirestore.instance
        .collection('users')
        .doc(currentUser.id)
        .snapshots()
        .listen((snapshot) {
      if (snapshot.exists) {
        currentUser = UserModel.toModel(snapshot.data()!);
        setState(() {}); // Refresh UI when data changes
      }
    });
  }

  void stopListeningToCurrentUser() {
    _userSubscription?.cancel(); // Stop listening when screen is disposed
  }

  @override
  void initState() {
    super.initState();
    startListeningToCurrentUser();
    super.initState();
    getAlphabet();
    getFollowedAndFollowingUsers();
  }

  @override
  void dispose() {
    stopListeningToCurrentUser();
    super.dispose();
  }

  List<String> getAlphabet() {
    return List<String>.generate(
        26, (index) => String.fromCharCode(index + 65));
  }

  @override
  Widget build(BuildContext context) {
    List<String> alphabet = getAlphabet();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            // physics: Sc,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 55.h,
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          SizedBox(height: 9.5.h),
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
                                      borderRadius: const BorderRadius.only(
                                        bottomLeft: Radius.circular(30),
                                        bottomRight: Radius.circular(30),
                                      ),
                                      child: FancyShimmerImage(
                                          imageUrl: (index ==
                                                  currentUser.images.length)
                                              ? currentUser.profileImage
                                              : currentUser.images[index],
                                          boxFit: BoxFit.cover));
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
                    ],
                  ),
                ),
                SizedBox(height: 3.h),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ...List.generate(4, (index) {
                            return Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 5.0),
                                child: onPress(
                                  ontap: () {
                                    setState(() {
                                      current = index;
                                    });
                                  },
                                  child: Container(
                                    height: 3.5.h,
                                    decoration: BoxDecoration(
                                        color: current == index
                                            ? MyColors.primary
                                            : const Color(0xffF3F3F3),
                                        borderRadius:
                                            BorderRadius.circular(40)),
                                    child: Center(
                                      child: text_widget(
                                          index == 0
                                              ? "Info".tr
                                              : index == 1
                                                  ? "Posts".tr
                                                  : index == 2
                                                      ? "Matches".tr
                                                      : "Friends".tr,
                                          fontSize: 13.sp,
                                          color: current == index
                                              ? Colors.white
                                              : Colors.black,
                                          fontWeight: current == index
                                              ? FontWeight.w700
                                              : FontWeight.w500),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          })
                        ],
                      ),
                      SizedBox(height: 3.h),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (current == 0)
                            ListView(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: [info()],
                            )
                          else if (current == 1)
                            ListView(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: [post()],
                            )
                          else if (current == 2)
                            ListView(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: [matchesPart(alphabet)],
                            )
                          else
                            ListView(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              children: [friendsPart()],
                            ),
                          SizedBox(height: 13.h),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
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
                  padding: const EdgeInsets.symmetric(horizontal: 22.0),
                  child: Row(children: [
                    onPress(
                        ontap: () {
                          widget.isBack
                              ? Get.back()
                              : Get.find<MyDrawerController>().toggleDrawer();
                        },
                        child: widget.isBack
                            ? Image.asset(
                                "assets/icons/back.png",
                                height: 2.h,
                              )
                            : Image.asset("assets/icons/draw.png",
                                height: 2.h)),
                    const Spacer(),
                    text_widget("Profile", fontSize: 18.sp)
                  ])),
            ),
          ),
        ],
      ),
    );
  }

  List<UserModel> checkUser = [];
  getFollowedAndFollowingUsers() async {
    for (var user in users) {
      if (user.following.contains(currentUser.id) &&
          currentUser.following.contains(user.id)) {
        checkUser.add(user);
        setState(() {});
      }
    }
  }

  Row matchesPart(List<String> alphabet) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Wrap GridView in a Column to prevent multiple scrolling
        Expanded(
          child: Column(
            children: [
              GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
                childAspectRatio: 0.60,
                padding: const EdgeInsets.all(0),
                shrinkWrap: true, // Prevents independent scrolling
                physics: const NeverScrollableScrollPhysics(),
                // Disables GridView scrolling
                children: List.generate(
                  checkUser.length,
                  (index) {
                    return InkWell(
                      onTap: () {
                        if (checkUser[index].id != currentUser.id) {
                          Get.to(ViewCard(user: checkUser[index]));
                        } else {
                          Get.to(const ProfilePage(
                            isBack: true,
                          ));
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xffE9E9E9),
                          ),
                        ),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: checkUser[index].profileImage == ""
                                  ? Image.asset("assets/images/img.png",
                                      fit: BoxFit.cover,
                                      height: 14.6.h,
                                      width: Get.width)
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: FancyShimmerImage(
                                          imageUrl:
                                              checkUser[index].profileImage,
                                          height: 14.6.h,
                                          width: Get.width,
                                          boxFit: BoxFit.cover),
                                    ),
                            ),
                            const Spacer(),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12.0),
                              child: Column(
                                children: [
                                  text_widget(
                                    checkUser[index].name,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: 1.h),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: MyColors.primary,
                                      borderRadius: BorderRadius.circular(40),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12.0, vertical: 2),
                                      child: text_widget(
                                          checkUser[index].countryName,
                                          color: Colors.white,
                                          fontSize: 11.sp),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Row friendsPart() {
    final FriendFirestoreServices friendService = FriendFirestoreServices();

    Stream<QuerySnapshot> getFirestoreStream() {
      var collection = FirebaseFirestore.instance.collection('users');

      switch (3) {
        case 1: // Request Sent
          return currentUser.requestsSent.isNotEmpty
              ? collection
                  .where('id', whereIn: currentUser.requestsSent)
                  .snapshots()
              : collection.where('id', isEqualTo: "").snapshots();

        case 2: // Request Received
          return currentUser.requestsRecived.isNotEmpty
              ? collection
                  .where('id', whereIn: currentUser.requestsRecived)
                  .snapshots()
              : collection.where('id', isEqualTo: "").snapshots();

        case 3: // Friends
          return currentUser.friends.isNotEmpty
              ? collection.where('id', whereIn: currentUser.friends).snapshots()
              : collection.where('id', isEqualTo: "").snapshots();

        default: // Users (Excluding Current User)
          return collection
              .where('id', isNotEqualTo: currentUser.id)
              .snapshots();
      }
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream:
                getFirestoreStream(), // 🔴 Stream listens for real-time updates
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(child: Text("You have no friends!"));
              }

              var users = snapshot.data!.docs.map((doc) {
                Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
                return UserModel.toModel(data);
              }).toList();

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(0),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0,
                  childAspectRatio: 0.9,
                ),
                itemCount: users.length,
                itemBuilder: (context, index) {
                  UserModel user = users[index];

                  // Determine Button Status
                  String buttonText;
                  Color buttonColor;
                  VoidCallback? onPressed;

                  if (currentUser.friends.contains(user.id)) {
                    buttonText = "Unfriend";
                    buttonColor = Colors.red;
                    onPressed = () async {
                      await friendService.unFriends(user);
                      setState(() {});
                    };
                  } else if (currentUser.requestsSent.contains(user.id)) {
                    buttonText = "Cancel Request";
                    buttonColor = Colors.orange;
                    onPressed = () async {
                      await friendService.cancelRequest(user);
                      setState(() {});
                    };
                  } else if (currentUser.requestsRecived.contains(user.id)) {
                    buttonText = "Accept";
                    buttonColor = Colors.green;
                    onPressed = () async {
                      await friendService.acceptRequest(user);
                      setState(() {});
                    };
                  } else {
                    buttonText = "Add Friend";
                    buttonColor = Colors.blue;
                    onPressed = () async {
                      await friendService.sendRequest(user);
                      setState(() {});
                    };
                  }

                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xffE9E9E9)),
                    ),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: InkWell(
                            onTap: () {
                              Get.to(ViewCard(user: user));
                            },
                            child: Image.network(
                              user.profileImage,
                              fit: BoxFit.cover,
                              height: 16.h,
                              width: Get.width,
                              errorBuilder: (context, error, stackTrace) =>
                                  Image.asset("assets/images/img.png"),
                            ),
                          ),
                        ),
                        const Spacer(),

                        // Friend Action Button
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  Get.to(ViewCard(user: user));
                                },
                                child: text_widget(
                                  user.firstName,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Spacer(),
                              InkWell(
                                onTap: onPressed,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: buttonColor,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12.0, vertical: 6),
                                    child: text_widget(
                                      buttonText,
                                      color: Colors.white,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget info() {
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
                        currentUser.travelerKinds[0],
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
                        child: currentUser.languages.length > 1
                            ? text_widget(
                                currentUser.languages[0] +
                                    " +${currentUser.languages.length - 1}",
                                fontSize: 13.sp,
                                color: Colors.black,
                              )
                            : text_widget(
                                currentUser.languages[0],
                                fontSize: 13.sp,
                                color: Colors.black,
                              ),
                      ),
                    )),
              ],
            ),
            SizedBox(height: 2.h),
            text_widget(currentUser.bio,
                fontSize: 15.sp,
                color: const Color(0xff646262),
                fontWeight: FontWeight.w400),
            SizedBox(height: 3.h),
            Row(
              children: [
                currentUser.fb.isEmpty
                    ? const SizedBox()
                    : InkWell(
                        onTap: () async {
                          await launchUrl(Uri.parse(
                              "https://www.facebook.com/${currentUser.fb}/"));
                        },
                        child:
                            Image.asset("assets/icons/fb1.png", height: 2.7.h)),
                currentUser.fb.isEmpty
                    ? const SizedBox()
                    : SizedBox(width: 7.w),
                currentUser.insta.isEmpty
                    ? const SizedBox()
                    : InkWell(
                        onTap: () async {
                          await launchUrl(Uri.parse(
                              "https://www.instagram.com/${currentUser.insta}/"));
                        },
                        child: Image.asset("assets/icons/insta.png",
                            height: 2.5.h)),
                currentUser.insta.isEmpty
                    ? const SizedBox()
                    : SizedBox(width: 7.w),
                currentUser.x.isEmpty
                    ? const SizedBox()
                    : InkWell(
                        onTap: () async {
                          await launchUrl(
                              Uri.parse("https://www.x.com/${currentUser.x}/"));
                        },
                        child:
                            Image.asset("assets/icons/xx.png", height: 2.5.h)),
              ],
            ),
            SizedBox(height: 3.h),
            text_widget("Interests: ",
                fontSize: 16.sp,
                color: Colors.black,
                fontWeight: FontWeight.w400),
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
            text_widget("Kind of traveler i am: ",
                fontSize: 16.sp,
                color: Colors.black,
                fontWeight: FontWeight.w400),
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
            text_widget("Preffered Accomodation:",
                fontSize: 16.sp,
                color: Colors.black,
                fontWeight: FontWeight.w400),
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
            text_widget("Languages:",
                fontSize: 16.sp,
                color: Colors.black,
                fontWeight: FontWeight.w400),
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
            text_widget("Preffered Regions:",
                fontSize: 16.sp,
                color: Colors.black,
                fontWeight: FontWeight.w400),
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
            currentUser.childrens.isEmpty
                ? const SizedBox()
                : SizedBox(height: 3.h),
            currentUser.childrens.isEmpty
                ? const SizedBox()
                : text_widget("Kids:",
                    fontSize: 16.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w400),
            SizedBox(height: 1.h),
            currentUser.childrens.isEmpty
                ? const SizedBox()
                : Wrap(
                    spacing: 2.w, // Space between items
                    runSpacing: 1.5.h, // Space between rows
                    children: currentUser.childrens.map((interest) {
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
                            interest +
                                " years old", // Use the interest from the list
                            fontSize: 14.sp,
                            color: Colors.black,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
            SizedBox(height: 3.h),
            text_widget("Routes:",
                fontSize: 16.sp,
                color: Colors.black,
                fontWeight: FontWeight.w400),
            SizedBox(height: 1.h),
            Column(
              children: currentUser.routes.map((route) {
                return routeWidget(
                  currentUser.routes.indexOf(route),
                  route.startDate,
                  route.endDate, // Use RouteModel's date property
                  route
                      .name, // Use RouteModel's name property (previously country)
                );
              }).toList(),
            ),
            SizedBox(height: 6.h),
          ],
        ));
  }

  Widget post() {
    return PaginateFirestore(
      key: Key(currentUser.id.toString()),
      onEmpty: Container(),
      shrinkWrap: true, // Allow it to fit within its parent
      physics:
          const NeverScrollableScrollPhysics(), // Disable its own scrolling
      itemBuilder: (context, documentSnapshots, index) {
        PostModel data = PostModel.toModel(
          documentSnapshots[index].data() as Map<String, dynamic>,
        );
        print('a');
        return PostWidget(post: data);
      },
      query: FirebaseFirestore.instance
          .collection('posts')
          .where('userId', isEqualTo: currentUser.id),
      itemBuilderType: PaginateBuilderType.listView,
      isLive: true,
    );
  }
}

Container routeWidget(index, DateTime startDate, endDate, String country) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xffCECECE),
        ),
        borderRadius: BorderRadius.circular(30)),
    child: Padding(
      padding: const EdgeInsets.all(14.0),
      child: Row(
        children: [
          text_widget(
              "${DateFormat('dd MMMM').format(startDate)} - ${DateFormat('dd MMMM').format(endDate)} $country",
              fontSize: 14.sp),
          const Spacer(),
        ],
      ),
    ),
  );
}
