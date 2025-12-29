import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/group.dart';
import 'package:traveler/models/notification.dart';
import 'package:traveler/models/post.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/home/chat/group_chat.dart';
import 'package:traveler/page/home/chat/postDetail.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';
import 'package:traveler/page/home/screens/view_card.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_widget.dart';
import 'package:timeago/timeago.dart' as timeago;

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int current = 0;

  @override
  void initState() {
    getGroupCount();
    super.initState();
  }

  Future<int> getUnreadNotifications(int type) async {
    var snapshot = await FirebaseFirestore.instance
        .collection('notifications')
        .where('receiverId', isEqualTo: currentUser.id)
        .where('type', isEqualTo: type)
        .where('read', isEqualTo: false)
        .get();

    return snapshot.docs.length;
  }

  Future<int> getGroupCount() async {
    var snapshot = await FirebaseFirestore.instance
        .collection('notifications')
        .where('receiverId', isEqualTo: currentUser.id)
        .where('type', isEqualTo: 3)
        .where('read', isEqualTo: false)
        .get();

    return snapshot.docs.length;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(color: Colors.white),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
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
                                  Get.find<MyDrawerController>().toggleDrawer();
                                },
                                child: Image.asset("assets/icons/draw.png",
                                    height: 2.h)),
                            const Spacer(),
                            text_widget("Notification", fontSize: 18.sp)
                          ],
                        ),
                        SizedBox(height: 3.h),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(4, (index) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 5.0),
                                child: GestureDetector(
                                  onTap: () {
                                    markNotificationsAsRead(index == 0
                                        ? 3
                                        : index == 1
                                            ? 4
                                            : index == 2
                                                ? 7
                                                : 5);
                                    setState(() {
                                      current = index;
                                    });
                                  },
                                  child: Stack(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          color: current == index
                                              ? MyColors.primary
                                              : const Color(0xffF3F3F3),
                                          borderRadius:
                                              BorderRadius.circular(40),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15.0, vertical: 8),
                                          child: Row(
                                            children: [
                                              if (index == 0 || index == 2)
                                                Image.asset(
                                                  index == 0
                                                      ? "assets/icons/grp.png"
                                                      : "assets/icons/no2.png",
                                                  height: 2.h,
                                                  color: current == index
                                                      ? Colors.white
                                                      : null,
                                                ),
                                              SizedBox(width: 2.w),
                                              text_widget(
                                                [
                                                  "Groups",
                                                  "Posts",
                                                  "Matches",
                                                  "Friends"
                                                ][index],
                                                fontSize: 14.sp,
                                                color: current == index
                                                    ? Colors.white
                                                    : Colors.black,
                                                fontWeight: current == index
                                                    ? FontWeight.w700
                                                    : FontWeight.w500,
                                              ),
                                              SizedBox(width: 1.w),
                                            ],
                                          ),
                                        ),
                                      ),

                                      // Notification Badge
                                      Positioned(
                                        right: 0,
                                        top: 2,
                                        child: FutureBuilder<int>(
                                          future:
                                              getUnreadNotifications(index == 0
                                                  ? 3
                                                  : index == 1
                                                      ? 4
                                                      : index == 2
                                                          ? 7
                                                          : 5),
                                          builder: (context, snapshot) {
                                            if (snapshot.hasData &&
                                                snapshot.data! > 0) {
                                              return CircleAvatar(
                                                  radius: .4.h,
                                                  backgroundColor: Colors.red);
                                            }
                                            return const SizedBox(); // Hide badge if no notifications
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                        SizedBox(height: 5.h),
                        Expanded(
                          child: StreamBuilder<QuerySnapshot>(
                            stream: FirebaseFirestore.instance
                                .collection('notifications')
                                .where('receiverId', isEqualTo: currentUser.id)
                                .where('type',
                                    isEqualTo: current == 0
                                        ? 3
                                        : current == 1
                                            ? 4
                                            : current == 2
                                                ? 7
                                                : 5)
                                .orderBy('date', descending: true)
                                .snapshots(), // 🔥 Use snapshots() instead of get() to listen live
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) {
                                return const Center(
                                    child: CircularProgressIndicator());
                              }

                              List<NotificationModel> notifications = snapshot
                                  .data!.docs
                                  .map((doc) => NotificationModel.fromMap(
                                      doc.data() as Map<String, dynamic>))
                                  .toList();

                              Map<String, int> notificationCounts = {};
                              List<NotificationModel> uniqueNotifications = [];

                              for (var notification in notifications) {
                                if (notification.type == 3) {
                                  if (notificationCounts
                                      .containsKey(notification.title)) {
                                    notificationCounts[notification.title] =
                                        notificationCounts[
                                                notification.title]! +
                                            1;
                                  } else {
                                    notificationCounts[notification.title] = 1;
                                    uniqueNotifications.add(notification);
                                  }
                                } else {
                                  uniqueNotifications.add(notification);
                                }
                              }

                              if (uniqueNotifications.isEmpty) {
                                return const Center(
                                    child: Text('No Notifications Found'));
                              }

                              return ListView.builder(
                                itemCount: uniqueNotifications.length,
                                itemBuilder: (context, index) {
                                  NotificationModel data =
                                      uniqueNotifications[index];

                                  if (!data.read) {
                                    FirebaseFirestore.instance
                                        .collection('notifications')
                                        .doc(data.id)
                                        .set({"read": true},
                                            SetOptions(merge: true));
                                  }

                                  // Modify title to include count if more than 1
                                  String displayTitle = data.title;
                                  if (data.type == 3 &&
                                      notificationCounts[data.title]! > 1) {
                                    displayTitle =
                                        "${data.title} (${notificationCounts[data.title]})";
                                  }

                                  return notificationWidget(data, displayTitle);
                                },
                              );
                            },
                          ),
                        )
                      ]))),
        ),
      ],
    );
  }

  Padding notificationWidget(NotificationModel model, title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: () async {
          if (!model.read) {
            await FirebaseFirestore.instance
                .collection('notifications')
                .doc(model.id)
                .set({"read": true}, SetOptions(merge: true));
          }
          if (model.type == 4) {
            PostModel post = (await Get.find<FirestoreServices>()
                    .getPost(model.additionalId)) ??
                PostModel();
            if (post.id != '') {
              Get.to(PostDetailScreen(
                post: post,
              ));
            } else {
              EasyLoading.showInfo('Post unavailbale!');
            }
          }
          if (model.type == 3) {
            await FirebaseFirestore.instance
                .collection('notifications')
                .doc(model.id)
                .delete();
            GroupModel group = (await Get.find<FirestoreServices>()
                    .getGroup(model.additionalId)) ??
                GroupModel();
            if (group.id != "") {
              await Get.to(GroupChatPage(group: group));
            } else {
              EasyLoading.showInfo('Group unavailbale!');
            }
            // setState(() {});
          }
          if (model.type == 7) {
            UserModel post = (await Get.find<FirestoreServices>()
                    .getUser(model.additionalId)) ??
                UserModel();
            if (post.id != "") {
              Get.to(ViewCard(
                user: post,
              ));
            } else {
              EasyLoading.showInfo('User unavailbale!');
            }
          }
        },
        child: Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 14.0, horizontal: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      model.userImg == "" || model.type == 3
                          ? model.type == 3
                              ? const SizedBox(
                                  width: 0,
                                )
                              : CircleAvatar(
                                  radius: 2.4.h,
                                  backgroundColor: MyColors.primary,
                                  child: const Icon(
                                    Icons.person,
                                    color: Colors.white,
                                  ),
                                )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: FancyShimmerImage(
                                  imageUrl: model.userImg,
                                  height: 5.h,
                                  width: 5.h,
                                  boxFit: BoxFit.cover),
                            ),
                      Expanded(
                          child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: model.type == 3 ? 0 : 12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            text_widget(
                              timeago
                                  .format(model.date, locale: 'en_short')
                                  .replaceAll('~', ''),
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w300,
                              color: MyColors.primary,
                            ),
                            SizedBox(height: 0.4.h),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                text_widget(
                                  title,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                                text_widget(model.body,
                                    fontSize: 14.6.sp,
                                    color: const Color(0xff8F8F8F)),
                                if (model.title.contains('has sent'))
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      InkWell(
                                        onTap: () async {
                                          if (!model.read) {
                                            await FirebaseFirestore.instance
                                                .collection('notifications')
                                                .doc(model.id)
                                                .set({"read": true},
                                                    SetOptions(merge: true));
                                          }
                                          UserModel? user;
                                          user = await Get.find<
                                                      FirestoreServices>()
                                                  .getUser(model.userId) ??
                                              UserModel();
                                          await FriendFirestoreServices()
                                              .acceptRequest(user);
                                          print('ooooo');
                                          NotificationModel notification =
                                              NotificationModel();
                                          notification.id = FirebaseFirestore
                                              .instance
                                              .collection('notifications')
                                              .doc()
                                              .id;
                                          notification.receiverId = user.id;
                                          notification.userId = currentUser.id;
                                          notification.userImg =
                                              currentUser.profileImage;
                                          notification.title =
                                              '${currentUser.firstName} ${currentUser.lastName} has accepted your friend request.';
                                          notification.userName =
                                              '${currentUser.firstName} ${currentUser.lastName}';
                                          notification.additionalId =
                                              currentUser.id;
                                          notification.type = 5;
                                          // notification.body = post.postDesc;
                                          await Get.find<FirestoreServices>()
                                              .setNotification(notification);

                                          print('ooooo2222');
                                          await FirebaseFirestore.instance
                                              .collection('notifications')
                                              .doc(model.id)
                                              .delete();
                                          print('deleted');
                                          setState(() {});
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: MyColors.primary,
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            "Accept",
                                            style: GoogleFonts.nunito(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      InkWell(
                                        onTap: () async {
                                          UserModel user = (await Get.find<
                                                      FirestoreServices>()
                                                  .getUser(model.userId)) ??
                                              UserModel();
                                          user.requestsSent
                                              .remove(currentUser.id);
                                          currentUser.requestsRecived
                                              .remove(model.userId);
                                          await Future.wait([
                                            FirebaseFirestore.instance
                                                .collection('users')
                                                .doc(user.id)
                                                .set(user.toJSON(),
                                                    SetOptions(merge: true)),
                                            FirebaseFirestore.instance
                                                .collection('users')
                                                .doc(currentUser.id)
                                                .set(currentUser.toJSON(),
                                                    SetOptions(merge: true)),
                                          ]);
                                          FirebaseFirestore.instance
                                              .collection('notifications')
                                              .doc(model.id)
                                              .delete();
                                          setState(() {});
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: Colors.grey[300]!,
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            "Decline",
                                            style: GoogleFonts.nunito(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ))
                    ],
                  ),
                ],
              ),
            )),
      ),
    );
  }
}
