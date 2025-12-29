import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:paginate_firestore/paginate_firestore.dart';

import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/group.dart';
import 'package:traveler/models/message.dart';
import 'package:traveler/models/notification.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/auth/profile_detail.dart';
import 'package:traveler/services/chatServices.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/pop.dart';

import '../../../../widgets/txt_widget.dart';
import 'bubble.dart';

class GroupChatPage extends StatefulWidget {
  GroupModel group;

  GroupChatPage({Key? key, required this.group}) : super(key: key);
  @override
  _GroupChatPageState createState() => _GroupChatPageState();
}

TextEditingController cont = TextEditingController();

class _GroupChatPageState extends State<GroupChatPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  void startListeningToUsers() {
    _usersSubscription = FirebaseFirestore.instance
        .collection('users')
        .snapshots()
        .listen((snapshot) {
      List<UserModel> updatedUsers =
          snapshot.docs.map((doc) => UserModel.toModel(doc.data())).toList();

      if (users != updatedUsers) {
        setState(() {
          users = updatedUsers;
          for (var id in currentUser.blockedUsers) {
            users.removeWhere((e) => e.id == id);
            setState(() {});
          }
        });
      }
    });
  }

  StreamSubscription? _usersSubscription;
  void stopListeningToUsers() {
    _usersSubscription?.cancel();
  }

  @override
  void initState() {
    super.initState();
    startListeningToUsers();
    _tabController =
        TabController(length: widget.group.topics.length, vsync: this);
    topic = widget.group.topics.isEmpty ? "" : widget.group.topics.first;
    setState(() {});
  }

  void sendMessageToGroup(String topic, MessageModel message) async {
    final groupRef = FirebaseFirestore.instance
        .collection('groups')
        .doc(widget.group.id)
        .collection('topics')
        .doc(topic)
        .collection('messages');

    // Save the message to Firestore
    await groupRef.doc(message.id).set(message.toJSON());

    // Optionally update the last message or metadata for the topic
    FirebaseFirestore.instance
        .collection('groups')
        .doc(widget.group.id)
        .collection('topics')
        .doc(topic)
        .set({
      'lastMessage': message.message,
      'timestamp': message.creationDate,
    }, SetOptions(merge: true));
  }

  String topic = '';

  @override
  void dispose() {
    stopListeningToUsers();
    super.dispose();
  }

  File? proImage;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        bottomNavigationBar: topic == ""
            ? const SizedBox()
            : SizedBox(
                child: Padding(
                    padding: EdgeInsets.only(
                        bottom:
                            MediaQuery.of(context).viewInsets.bottom + 1.3.h,
                        left: 3.w),
                    child: SafeArea(
                      top: false,
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                                controller: cont,
                                style: GoogleFonts.roboto(
                                    fontSize: 16.sp, color: Colors.black),
                                decoration: InputDecoration(
                                  //  border: InputBorder.none,
                                  border: InputBorder.none,
                                  filled: true,
                                  fillColor: const Color(0xffF3F3F3),
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 40, vertical: 15),
                                  suffixIconConstraints:
                                      BoxConstraints(minWidth: 10.w),

                                  prefixIconConstraints:
                                      BoxConstraints(minWidth: 15.w),
                                  prefixIcon: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(width: 4.w),
                                      InkWell(
                                        onTap: () async {
                                          final ImagePicker picker =
                                              ImagePicker();
                                          final XFile? image =
                                              await picker.pickImage(
                                                  source: ImageSource.gallery);
                                          if (image != null) {
                                            proImage = File(image.path);
                                          }

                                          if (proImage != null) {
                                            EasyLoading.show();

                                            String image = await uploadPic(
                                                'groups', proImage!);
                                            if (image == 'nil') {
                                              EasyLoading.dismiss();
                                              EasyLoading.showInfo(
                                                  'Error occurred',
                                                  duration: const Duration(
                                                      seconds: 2));
                                            } else {
                                              final message = MessageModel()
                                                ..id = FirebaseFirestore
                                                    .instance
                                                    .collection('groups')
                                                    .doc(widget.group.id)
                                                    .collection('topics')
                                                    .doc(widget.group.topics[
                                                        _tabController.index])
                                                    .collection('messages')
                                                    .doc()
                                                    .id
                                                ..ownerId = currentUser.id
                                                ..ownerImage =
                                                    currentUser.profileImage
                                                ..ownerName = currentUser.name
                                                ..message = image;
                                              message.type = 3;
                                              sendMessageToGroup(
                                                widget.group.topics[
                                                    _tabController.index],
                                                message,
                                              );
                                              NotificationModel notification =
                                                  NotificationModel();

                                              for (var user in users) {
                                                if (user.groupsJoined.contains(
                                                    widget.group.id)) {
                                                  if (user.id ==
                                                      currentUser.id) {
                                                  } else {
                                                    notification =
                                                        NotificationModel();
                                                    notification.id =
                                                        FirebaseFirestore
                                                            .instance
                                                            .collection(
                                                                'notifications')
                                                            .doc()
                                                            .id;
                                                    notification.receiverId =
                                                        user.id;
                                                    notification.userId =
                                                        currentUser.id;
                                                    notification.userImg =
                                                        currentUser
                                                            .profileImage;
                                                    notification.title =
                                                        widget.group.groupName;
                                                    notification.userName =
                                                        widget.group.groupName;
                                                    notification.additionalId =
                                                        widget.group.id;
                                                    notification.type = 3;
                                                    notification.body =
                                                        'New message in ${widget.group.topics[_tabController.index]} topic';
                                                    Get.find<
                                                            FirestoreServices>()
                                                        .setNotification(
                                                            notification);
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        },
                                        child: Image.asset(
                                          "assets/icons/link.png",
                                          height: 2.4.h,
                                        ),
                                      ),
                                    ],
                                  ),
                                  hintText: "Write Here",
                                  hintStyle: GoogleFonts.poppins(
                                      color: Colors.black54, fontSize: 15.sp),
                                )),
                          ),
                          SizedBox(width: 2.w),
                          InkWell(
                            onTap: () {
                              if (cont.text.trim().isEmpty) return;

                              final message = MessageModel()
                                ..id = FirebaseFirestore.instance
                                    .collection('groups')
                                    .doc(widget.group.id)
                                    .collection('topics')
                                    .doc(widget
                                        .group.topics[_tabController.index])
                                    .collection('messages')
                                    .doc()
                                    .id
                                ..ownerId = currentUser.id
                                ..ownerImage = currentUser.profileImage
                                ..ownerName = currentUser.name
                                ..message = cont.text.trim();
                              sendMessageToGroup(
                                widget.group.topics[_tabController.index],
                                message,
                              );
                              NotificationModel notification =
                                  NotificationModel();

                              for (var user in users) {
                                if (user.groupsJoined
                                    .contains(widget.group.id)) {
                                  if (user.id == currentUser.id) {
                                  } else {
                                    notification = NotificationModel();
                                    notification.id = FirebaseFirestore.instance
                                        .collection('notifications')
                                        .doc()
                                        .id;
                                    notification.receiverId = user.id;
                                    notification.userId = currentUser.id;
                                    notification.userImg =
                                        currentUser.profileImage;
                                    notification.title = widget.group.groupName;
                                    notification.userName =
                                        widget.group.groupName;
                                    notification.additionalId = widget.group.id;
                                    notification.type = 3;
                                    notification.body =
                                        'New message in ${widget.group.topics[_tabController.index]} topic';
                                    Get.find<FirestoreServices>()
                                        .setNotification(notification);
                                  }
                                }
                              }

                              cont.clear();
                            },
                            child: Image.asset(
                              "assets/icons/m3.png",
                              height: 5.h,
                            ),
                          ),
                          SizedBox(width: 2.w),
                        ],
                      ),
                    )),
              ),
        body: SafeArea(
          child: Column(
            children: [
              // Header Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    onPress(
                      ontap: () {
                        Get.back();
                      },
                      child: Image.asset("assets/icons/back.png", height: 2.h),
                    ),
                    SizedBox(width: 5.w),
                    Expanded(
                      // width: 50.w,
                      child: text_widget(widget.group.groupName,
                          fontSize: 16.sp, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 2.w),
                    currentUser.id == widget.group.ownerId
                        ? Column(
                            children: [
                              onPress(
                                ontap: () async {
                                  await showDialog(
                                      useSafeArea: false,
                                      context: context,
                                      barrierDismissible: true,
                                      barrierColor:
                                          Colors.grey.withOpacity(0.6),
                                      builder: (context) =>
                                          DiscustionTopic(widget.group));
                                  widget.group =
                                      await Get.put(FirestoreServices())
                                              .getGroup(widget.group.id) ??
                                          GroupModel();
                                  _tabController = TabController(
                                      length: widget.group.topics.length,
                                      vsync: this);
                                  topic = widget.group.topics.isEmpty
                                      ? ""
                                      : widget.group.topics.first;
                                  setState(() {});
                                },
                                child: Image.asset("assets/icons/topic.png",
                                    height: 2.5.h),
                              ),
                              const SizedBox(height: 5),
                              onPress(
                                ontap: () async {
                                  await showDialog(
                                      useSafeArea: false,
                                      context: context,
                                      barrierDismissible: true,
                                      barrierColor:
                                          Colors.grey.withOpacity(0.6),
                                      builder: (context) =>
                                          AddUserstoGroup(widget.group));

                                  setState(() {});
                                },
                                child: Image.asset("assets/images/adduser.png",
                                    height: 2.5.h),
                              ),
                            ],
                          )
                        : const SizedBox(),
                    // SizedBox(width: 3.w),
                    // Icon(Remix.more_line, color: MyColors.primary, size: 4.h),
                  ],
                ),
              ),
              SizedBox(height: 2.h),

              // Tabs for Topics
              Row(
                children: [
                  Expanded(
                    child: TabBar(
                      tabAlignment: TabAlignment.start,
                      controller: _tabController,
                      isScrollable: true,
                      labelColor: MyColors.primary,
                      indicatorColor: MyColors.primary,
                      onTap: (value) {
                        setState(() {
                          topic = widget.group.topics[value];
                          print('Selected topic: $topic'); // Debugging
                        });
                      },
                      tabs: widget.group.topics.asMap().entries.map((entry) {
                        int index = entry.key;
                        String topic = entry.value;

                        return Tab(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(topic),
                              if (currentUser.id == widget.group.ownerId ||
                                  currentUser.email == 'mail@linkease.app') ...[
                                const SizedBox(
                                    width: 8), // Space between text and icon
                                GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          backgroundColor: Colors.white,
                                          title: const Text("Delete Topic"),
                                          content: const Text(
                                              "Are you sure you want to delete this topic?"),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.of(context).pop(),
                                              child: const Text(
                                                "Cancel",
                                                style: TextStyle(
                                                    color: Colors.black),
                                              ),
                                            ),
                                            TextButton(
                                              onPressed: () async {
                                                widget.group.topics
                                                    .removeAt(index);
                                                await Get.put(
                                                        FirestoreServices())
                                                    .updateGroup(widget.group);
                                                widget.group = await Get.put(
                                                            FirestoreServices())
                                                        .getGroup(
                                                            widget.group.id) ??
                                                    GroupModel();
                                                _tabController = TabController(
                                                    length: widget
                                                        .group.topics.length,
                                                    vsync: this);
                                                topic = widget
                                                        .group.topics.isEmpty
                                                    ? ""
                                                    : widget.group.topics.first;
                                                setState(() {});
                                                Get.back();
                                                Navigator.of(context).pop();
                                              },
                                              child: const Text("Delete",
                                                  style: TextStyle(
                                                      color: Colors.red)),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  child: const Icon(Icons.delete,
                                      color: Colors.red, size: 18),
                                ),
                              ],
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),

              Expanded(
                child: topic == ""
                    ? Center(
                        child: text_widget('Add Topics!'),
                      )
                    : PaginateFirestore(
                        key: Key(topic),
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        query: FirebaseFirestore.instance
                            .collection('groups')
                            .doc(widget.group.id)
                            .collection('topics')
                            .doc(topic)
                            .collection('messages')
                            .orderBy('creationDate', descending: true),
                        itemBuilderType: PaginateBuilderType.listView,
                        itemBuilder: (context, documentSnapshots, index) {
                          if (documentSnapshots[index].exists) {
                            final data = documentSnapshots[index].data()
                                as Map<String, dynamic>;
                            final message = MessageModel.toModel(data);
                            return message.ownerId == currentUser.id
                                ? Bubble(message, currentUser.name)
                                : Bubble2(message, message.ownerName);
                          }
                          return Container();
                        },
                        onEmpty: const Center(child: Text("No messages yet.")),
                        reverse: true,
                        isLive: true,
                      ),
              ),
            ],
          ),
        ),
      );
}

List<String> type = [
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

List<String> language = [
  "English",
  "German",
  "Spanish",
  "French",
  "Other",
];
Widget selectPopup(String title, List<String> options) => SizedBox(
      height: 3.h,
      child: PopupMenuButton<int>(
        color: const Color(0xffF9F8F8),
        padding: EdgeInsets.zero,

        splashRadius: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        // constraints: BoxConstraints(maxWidth: 150, maxHeight: options.length * 20.0),

        itemBuilder: (context) => [
          for (int i = 0; i < options.length; i++) ...[
            PopupMenuItem(
              value: i,
              height: 40.0, // Set a specific height for each item
              padding: const EdgeInsets.symmetric(
                  horizontal: 16), // Customize item padding
              child: text_widget(options[i],
                  fontWeight: FontWeight.w300, fontSize: 13.sp),
            ),
            if (i < options.length - 1) const PopupMenuDivider(),
          ],
        ],
        onCanceled: () {},
        onSelected: (value) {
          print(value);
        },
        icon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: text_widget(title,
                  fontWeight: FontWeight.w300, fontSize: 13.sp),
            ),
            const Spacer(),
            Image.asset(
              "assets/images/drop.png",
              height: 0.8.h, // Adjusted height for visibility
            ),
          ],
        ),
        offset: const Offset(0, 50),
      ),
    );

Widget languagePop(String title, List<String> options) => PopupMenuButton<int>(
      color: const Color(0xffF9F8F8),
      // constraints: BoxConstraints.expand(width: 37.w, height: 12.6.h),
      // surfaceTintColor: Colors.red,
      padding: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 1,
          child: text_widget("Sailor".tr,
              fontWeight: FontWeight.w300, fontSize: 15.sp),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: 1,
          child: text_widget("Backpackers".tr,
              fontWeight: FontWeight.w300, fontSize: 15.sp),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: 1,
          child: text_widget("Camper",
              fontWeight: FontWeight.w300, fontSize: 15.sp),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: 1,
          child: text_widget("Family".tr,
              fontWeight: FontWeight.w300, fontSize: 15.sp),
        ),
      ],

      // initialValue: 0,
      onCanceled: () {},
      onSelected: (value) {
        // Get.back();
        // value==1?setState(() {
        //   isEdit=true;
        // }):  Get.to(PopupView(index: 3,),transition: Transition.fadeIn);
        print(value);
      },
      icon: Row(
        children: [
          Image.asset(
            "assets/images/drop.png",
            height: 0.8.h,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: text_widget(title,
                fontWeight: FontWeight.w300, fontSize: 13.sp),
          ),
          // SizedBox(width: 2.w),
        ],
      ),
      offset: const Offset(0, 50),
    );

String? selectedLanguage;

Widget selectPopupGroup(
        String title, List<String> options, Function(String) onSelected) =>
    SizedBox(
      height: 3.h,
      child: PopupMenuButton<int>(
        color: const Color(0xffF9F8F8),
        padding: EdgeInsets.zero,
        splashRadius: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        itemBuilder: (context) => [
          for (int i = 0; i < options.length; i++) ...[
            PopupMenuItem(
              value: i,
              height: 40.0,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: text_widget(options[i],
                  fontWeight: FontWeight.w300, fontSize: 13.sp),
            ),
            if (i < options.length - 1) const PopupMenuDivider(),
          ],
        ],
        onSelected: (value) {
          onSelected(options[value]);
        },
        icon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: text_widget(title,
                  fontWeight: FontWeight.w300, fontSize: 13.sp),
            ),
            const Spacer(),
            Image.asset(
              "assets/images/drop.png",
              height: 0.8.h,
            ),
          ],
        ),
        offset: const Offset(0, 50),
      ),
    );
