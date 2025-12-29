import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:paginate_firestore/paginate_firestore.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/notification.dart';
import 'package:traveler/models/post.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/home/chat/all_chat.dart';
import 'package:traveler/page/home/chat/chat_page.dart';
import 'package:traveler/page/home/chat/chat_widgets.dart';
import 'package:traveler/page/home/screens/profile_page.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class ViewCard extends StatefulWidget {
  UserModel user;
  ViewCard({Key? key, required this.user}) : super(key: key);

  @override
  State<ViewCard> createState() => _ViewCardState();
}

class _ViewCardState extends State<ViewCard> {
  PageController controller = PageController();
  int selectPage = 0;
  int current = 0;
  StreamSubscription? _userSubscription;

  void startListeningTotUser() {
    _userSubscription = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.user.id)
        .snapshots()
        .listen((snapshot) {
      if (snapshot.exists) {
        widget.user = UserModel.toModel(snapshot.data()!);
        setState(() {}); // Refresh UI when data changes
      }
    });
  }

  void stopListeningToUser() {
    _userSubscription?.cancel(); // Stop listening when screen is disposed
  }

  StreamSubscription? _currentuserSubscription;

  void startListeningToCurrentUser() {
    _currentuserSubscription = FirebaseFirestore.instance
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
    _currentuserSubscription
        ?.cancel(); // Stop listening when screen is disposed
  }

  @override
  void initState() {
    super.initState();
    startListeningToCurrentUser();
    stopListeningToUser();
    super.initState();
  }

  @override
  void dispose() {
    stopListeningToCurrentUser();
    stopListeningToUser();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          // padding: EdgeInsets.zero,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 50.h,
              child: Stack(
                children: [
                  SizedBox(
                    height: 50.h,
                    child: PageView.builder(
                        controller: controller,
                        itemCount: widget.user.images.length + 1,
                        onPageChanged: (value) {
                          setState(() {
                            selectPage = value;
                          });
                        },
                        itemBuilder: (context, index) {
                          return ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: FancyShimmerImage(
                                imageUrl: (index == widget.user.images.length)
                                    ? widget.user.profileImage
                                    : widget.user.images[index],
                                boxFit: BoxFit.cover,
                                width: Get.width,
                                height: Get.height,
                              ));
                        }),
                  ),
                  Positioned.fill(
                      bottom: 3.h,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: SmoothPageIndicator(
                          controller: controller,
                          count: widget.user.images.length + 1,
                          axisDirection: Axis.horizontal,
                          effect: WormEffect(
                              dotColor: Colors.white.withOpacity(0.3),
                              activeDotColor: MyColors.white,
                              dotHeight: 1.h,
                              dotWidth: 1.h),
                        ),
                      )),
                  Positioned.fill(
                      child: Align(
                    alignment: Alignment.topLeft,
                    child: SafeArea(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: onPress(
                          ontap: () {
                            Get.back();
                          },
                          child: Image.asset(
                            "assets/icons/back.png",
                            height: 2.5.h,
                            color: Colors.white,
                          )),
                    )),
                  )),
                ],
              ),
            ),
            SizedBox(height: 3.h),
            Center(
              child: Container(
                width: 75.w,
                decoration: BoxDecoration(
                    color: MyColors.white,
                    border: Border.all(
                      color: const Color(0xffE0E0E0),
                    ),
                    borderRadius: BorderRadius.circular(40)),
                child: Row(
                  children: [
                    Expanded(
                      child: gradientButton("Info",
                          font: 15,
                          txtColor: current == 0
                              ? MyColors.white
                              : Colors.black, ontap: () {
                        setState(() {
                          current = 0;
                        });
                      },
                          radius: BorderRadius.circular(40),
                          width: 22.0,
                          height: 4.5,
                          isColor: true,
                          clr: current == 0
                              ? MyColors.primary
                              : Colors.transparent),
                    ),
                    Expanded(
                      child: gradientButton("Posts",
                          font: 15,
                          txtColor: current == 1
                              ? MyColors.white
                              : Colors.black, ontap: () {
                        setState(() {
                          current = 1;
                        });
                      },
                          radius: BorderRadius.circular(40),
                          width: 22.0,
                          height: 4.5,
                          isColor: true,
                          clr: current == 1
                              ? MyColors.primary
                              : Colors.transparent),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 3.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: current == 1
                  ? ListView(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        PaginateFirestore(
                            key: Key(currentUser.id.toString()),
                            onEmpty: Container(),
                            shrinkWrap:
                                true, // Allow it to fit within its parent
                            physics:
                                const NeverScrollableScrollPhysics(), // Disable its own scrolling
                            // padding: EdgeInsets.only(bottom: 13.h),
                            itemBuilder: (context, documentSnapshots, index) {
                              PostModel data = PostModel.toModel(
                                  documentSnapshots[index].data()
                                      as Map<String, dynamic>);
                              print('a');
                              return PostWidget(post: data);
                            },
                            query: FirebaseFirestore.instance
                                .collection('posts')
                                .where('userId', isEqualTo: widget.user.id),
                            itemBuilderType: PaginateBuilderType.listView,
                            isLive: true),
                        SizedBox(
                          height: 20.h,
                        )
                      ],
                    )
                  : infoSection(context),
            )
          ],
        ),
      ),
    );
  }

  Column infoSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            text_widget(widget.user.name,
                fontSize: 21.sp, fontWeight: FontWeight.w600),
            const Spacer(),
            InkWell(
                onTap: () async {
                  if (currentUser.following.contains(widget.user.id)) {
                    currentUser.following.remove(widget.user.id);
                    Get.find<FirestoreServices>().unfollow(widget.user);
                    await Get.find<FirestoreServices>().updateUser(currentUser);
                    //other user
                    widget.user.followers.remove(currentUser.id);
                    await Get.find<FirestoreServices>().updateUser(widget.user);
                  } else {
                    currentUser.following.add(widget.user.id);
                    currentUser.matches.add(widget.user.id);
                    Get.find<FirestoreServices>().follow(widget.user);
                    await Get.find<FirestoreServices>().updateUser(currentUser);
                    //other user
                    widget.user.followers.add(currentUser.id);
                    await Get.find<FirestoreServices>().updateUser(widget.user);
                  }

                  setState(() => {});
                },
                child: Icon(
                    currentUser.following.contains(widget.user.id)
                        ? Remix.heart_fill
                        : Remix.heart_line,
                    color: currentUser.following.contains(widget.user.id)
                        ? Colors.red
                        : Colors.black,
                    size: 3.5.h))
          ],
        ),
        SizedBox(height: 2.h),
        Wrap(
          alignment: WrapAlignment.start,
          runAlignment: WrapAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 0),
              child: Container(
                decoration: BoxDecoration(
                    color: MyColors.primary1,
                    borderRadius: BorderRadius.circular(40)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6),
                  child: text_widget(
                    "${widget.user.age} years",
                    fontSize: 13.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(width: 1.w),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 0),
              child: Container(
                decoration: BoxDecoration(
                    color: MyColors.primary,
                    borderRadius: BorderRadius.circular(40)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6),
                  child: text_widget(
                    widget.user.countryName,
                    fontSize: 13.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(width: 1.w),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 0),
              child: Container(
                decoration: BoxDecoration(
                    color: const Color(0xffF8F8F8),
                    borderRadius: BorderRadius.circular(40)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6),
                  child: text_widget(
                    widget.user.travelerKinds[0],
                    fontSize: 13.sp,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            SizedBox(width: 1.w),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 0),
              child: Container(
                decoration: BoxDecoration(
                    color: const Color(0xffF8F8F8),
                    borderRadius: BorderRadius.circular(40)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6),
                  child: text_widget(
                    widget.user.interests.isEmpty
                        ? ''
                        : widget.user.interests[0],
                    fontSize: 13.sp,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            SizedBox(width: 1.w),
            Padding(
              padding: EdgeInsets.only(top: .6.h),
              child: Wrap(
                spacing: 2.w, // Space between items
                runSpacing: 1.5.h, // Space between rows
                children: widget.user.languages.map((interest) {
                  return Container(
                    decoration: BoxDecoration(
                        // color: Color(0xffF8F8F8),
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(color: Colors.grey.shade300)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14.0, vertical: 5),
                      child: text_widget(
                        interest, // Use the interest from the list
                        fontSize: 13.sp,
                        color: Colors.black,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
        SizedBox(height: 2.h),
        text_widget(widget.user.bio,
            fontSize: 15.sp,
            color: const Color(0xff646262),
            fontWeight: FontWeight.w400),
        widget.user.fb.isEmpty &&
                widget.user.insta.isEmpty &&
                widget.user.x.isEmpty
            ? const SizedBox()
            : SizedBox(height: 3.h),
        Row(
          children: [
            widget.user.fb.isEmpty
                ? const SizedBox()
                : InkWell(
                    onTap: () async {
                      await launchUrl(Uri.parse(
                          "https://www.facebook.com/${widget.user.fb}/"));
                    },
                    child: Image.asset("assets/icons/fb1.png", height: 2.7.h)),
            widget.user.fb.isEmpty ? const SizedBox() : SizedBox(width: 7.w),
            widget.user.insta.isEmpty
                ? const SizedBox()
                : InkWell(
                    onTap: () async {
                      await launchUrl(Uri.parse(
                          "https://www.instagram.com/${widget.user.insta}/"));
                    },
                    child:
                        Image.asset("assets/icons/insta.png", height: 2.5.h)),
            widget.user.insta.isEmpty ? const SizedBox() : SizedBox(width: 7.w),
            widget.user.x.isEmpty
                ? const SizedBox()
                : InkWell(
                    onTap: () async {
                      await launchUrl(
                          Uri.parse("https://www.x.com/${widget.user.x}/"));
                    },
                    child: Image.asset("assets/icons/xx.png", height: 2.5.h)),
          ],
        ),
        SizedBox(height: 3.h),
        text_widget("Interests: ",
            fontSize: 16.sp, color: Colors.black, fontWeight: FontWeight.w400),
        SizedBox(height: 1.h),
        Wrap(
          spacing: 2.w, // Space between items
          runSpacing: 1.5.h, // Space between rows
          children: widget.user.interests.map((interest) {
            return Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xff939393),
                ),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18.0, vertical: 6),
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
            fontSize: 16.sp, color: Colors.black, fontWeight: FontWeight.w400),
        SizedBox(height: 1.h),
        Wrap(
          spacing: 2.w, // Space between items
          runSpacing: 1.5.h, // Space between rows
          children: widget.user.travelerKinds.map((interest) {
            return Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xff939393),
                ),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18.0, vertical: 6),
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
            fontSize: 16.sp, color: Colors.black, fontWeight: FontWeight.w400),
        SizedBox(height: 1.h),
        Wrap(
          spacing: 2.w, // Space between items
          runSpacing: 1.5.h, // Space between rows
          children: widget.user.preferedAccomodations.map((interest) {
            return Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xff939393),
                ),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18.0, vertical: 6),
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
            fontSize: 16.sp, color: Colors.black, fontWeight: FontWeight.w400),
        SizedBox(height: 1.h),
        Wrap(
          spacing: 2.w, // Space between items
          runSpacing: 1.5.h, // Space between rows
          children: widget.user.languages.map((interest) {
            return Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xff939393),
                ),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18.0, vertical: 6),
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
            fontSize: 16.sp, color: Colors.black, fontWeight: FontWeight.w400),
        SizedBox(height: 1.h),
        Wrap(
          spacing: 2.w, // Space between items
          runSpacing: 1.5.h, // Space between rows
          children: widget.user.preferedRegions.map((interest) {
            return Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xff939393),
                ),
                borderRadius: BorderRadius.circular(40),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18.0, vertical: 6),
                child: text_widget(
                  interest, // Use the interest from the list
                  fontSize: 14.sp,
                  color: Colors.black,
                ),
              ),
            );
          }).toList(),
        ),
        widget.user.childrens.isEmpty
            ? const SizedBox()
            : widget.user.childrens.isEmpty
                ? const SizedBox()
                : SizedBox(height: 3.h),
        widget.user.childrens.isEmpty
            ? const SizedBox()
            : text_widget("Kids:",
                fontSize: 16.sp,
                color: Colors.black,
                fontWeight: FontWeight.w400),
        SizedBox(height: 1.h),
        widget.user.childrens.isEmpty
            ? const SizedBox()
            : Wrap(
                spacing: 2.w, // Space between items
                runSpacing: 1.5.h, // Space between rows
                children: widget.user.childrens.map((interest) {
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
        widget.user.routes.isEmpty
            ? const SizedBox()
            : text_widget("Routes:",
                fontSize: 16.sp,
                color: Colors.black,
                fontWeight: FontWeight.w400),
        widget.user.routes.isEmpty ? const SizedBox() : SizedBox(height: 1.h),
        Column(
          children: widget.user.routes.map((route) {
            return routeWidget(
              widget.user.routes.indexOf(route),
              route.startDate,
              route.endDate, // Use RouteModel's date property
              route.name, // Use RouteModel's name property (previously country)
            );
          }).toList(),
        ),

        // Image.asset("assets/icons/pp.png"),
        SizedBox(height: 4.h),
        Row(children: [
          const Spacer(),
          gradientButton(
            currentUser.friends.contains(widget.user.id)
                ? "Unfriend"
                : currentUser.requestsSent.contains(widget.user.id)
                    ? "Cancel Request"
                    : currentUser.requestsRecived.contains(widget.user.id)
                        ? "Accept Request"
                        : "Add Friend",
            height: 5,
            ontap: () async {
              if (currentUser.friends.contains(widget.user.id)) {
                // Unfriend logic
                bool confirm = await showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      backgroundColor: Colors.white,
                      title: Text(
                        "Confirm Action",
                        style: GoogleFonts.nunito(fontWeight: FontWeight.bold),
                      ),
                      content: Text(
                        "Are you sure you want to unfriend ${widget.user.firstName}?",
                        style: GoogleFonts.nunito(fontSize: 16),
                      ),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.black,
                            backgroundColor: Colors.grey[300],
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text("Cancel"),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {
                            FriendFirestoreServices().unFriends(widget.user);
                            Navigator.of(context).pop(true);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: MyColors.grey,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text("Unfriend",
                              style: GoogleFonts.nunito(color: Colors.white)),
                        ),
                      ],
                    );
                  },
                );

                if (confirm == true) {
                  setState(() {}); // Refresh UI after action
                }
              } else if (currentUser.requestsSent.contains(widget.user.id)) {
                // Cancel Request logic
                FriendFirestoreServices().cancelRequest(widget.user);
                setState(() {}); // Refresh UI after action
              } else if (currentUser.requestsRecived.contains(widget.user.id)) {
                // Accept Request logic
                FriendFirestoreServices().acceptRequest(widget.user);

                NotificationModel notification = NotificationModel()
                  ..id = FirebaseFirestore.instance
                      .collection('notifications')
                      .doc()
                      .id
                  ..receiverId = widget.user.id
                  ..userId = currentUser.id
                  ..userImg = currentUser.profileImage
                  ..title =
                      '${currentUser.firstName} has accepted your friend request.'
                  ..userName = currentUser.firstName.capitalizeFirst.toString()
                  ..additionalId = currentUser.id
                  ..type = 5;

                Get.find<FirestoreServices>().setNotification(notification);
                setState(() {}); // Refresh UI after action
              } else {
                // Send Friend Request logic
                bool confirm = await showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      backgroundColor: Colors.white,
                      title: Text(
                        "Confirm Action",
                        style: GoogleFonts.nunito(fontWeight: FontWeight.bold),
                      ),
                      content: Text(
                        "Are you sure you want to send a friend request to ${widget.user.firstName} ${widget.user.lastName}?",
                        style: GoogleFonts.nunito(fontSize: 16),
                      ),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.black,
                            backgroundColor: Colors.grey[300],
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text("Cancel"),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {
                            FriendFirestoreServices().sendRequest(widget.user);

                            NotificationModel notification = NotificationModel()
                              ..id = FirebaseFirestore.instance
                                  .collection('notifications')
                                  .doc()
                                  .id
                              ..receiverId = widget.user.id
                              ..userId = currentUser.id
                              ..userImg = currentUser.profileImage
                              ..title =
                                  '${currentUser.firstName} ${currentUser.lastName} has sent you a friend request.'
                              ..userName = currentUser.firstName.capitalizeFirst
                                  .toString()
                              ..additionalId = currentUser.id
                              ..type = 5;

                            Get.find<FirestoreServices>()
                                .setNotification(notification);
                            Navigator.of(context).pop(true);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: MyColors.primary,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text("Send Request",
                              style: GoogleFonts.nunito(color: Colors.white)),
                        ),
                      ],
                    );
                  },
                );

                if (confirm == true) {
                  setState(() {}); // Refresh UI after action
                }
              }
            },
            width: 10.w,
            isColor: true,
            // radius: 10,
            font: 15.sp,
            clr: currentUser.friends.contains(widget.user.id) ||
                    currentUser.requestsSent.contains(widget.user.id)
                ? MyColors.grey
                : MyColors.primary,
          ),
          SizedBox(width: 5.w),
          InkWell(
              onTap: () {
                Get.to(UserChatPage(widget.user));
              },
              child: Image.asset("assets/icons/ch1.png", height: 6.4.h)),
          const Spacer(),
        ]),
        SizedBox(height: 10.h),
      ],
    );
  }
}

Container postWidget(PostModel post) {
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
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
                backgroundImage: NetworkImage(post.userImage),
              ),
              SizedBox(width: 2.w),
              text_widget(post.userName,
                  fontSize: 14.sp, fontWeight: FontWeight.w600),
            ],
          ),
        ),
        SizedBox(height: 1.5.h),
        post.postImage != ""
            ? FancyShimmerImage(
                imageUrl: post.postImage,
                height: 17.h,
                boxFit: BoxFit.cover,
                width: Get.width,
              )
            : text_widget(post.description,
                fontSize: 14.sp, fontWeight: FontWeight.w600),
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
              text_widget("21", fontSize: 14.sp, fontWeight: FontWeight.w600),
            ],
          ),
        ),
        SizedBox(height: 1.5.h),
      ],
    ),
  );
}
