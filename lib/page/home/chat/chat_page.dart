import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:paginate_firestore/paginate_firestore.dart';

import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/message.dart';
import 'package:traveler/models/notification.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/home/screens/view_card.dart';
import 'package:traveler/services/chatServices.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../widgets/txt_widget.dart';
import 'bubble.dart';

class UserChatPage extends StatefulWidget {
  UserModel user;

  UserChatPage(
    this.user, {
    Key? key,
  }) : super(key: key);
  @override
  _UserChatPageState createState() => _UserChatPageState();
}

TextEditingController cont = TextEditingController();

class _UserChatPageState extends State<UserChatPage> {
  String firstSenderId = '';
  int messageCount = 0;
  getCount() async {
    Map<String, dynamic> result = await Get.find<FirestoreServices>()
        .getChatMessageCountWithFirstSender(widget.user.id);
    messageCount = result['messageCount'];
    firstSenderId = result['firstSenderId'];
    print(firstSenderId);
    setState(() {});
  }

  @override
  void initState() {
    getCount();
    isDone = false;
    super.initState();
  }

  Widget myPop() => PopupMenuButton<int>(
        color: const Color(0xffF9F8F8),
        padding: const EdgeInsets.all(0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        itemBuilder: (context) => [
          PopupMenuItem(
            value: 1,
            child: text_widget("Block",
                fontWeight: FontWeight.w300, fontSize: 15.sp),
          ),
          const PopupMenuDivider(),
          PopupMenuItem(
            value: 2,
            child: text_widget("Clear Conversation",
                fontWeight: FontWeight.w300, fontSize: 15.sp),
          ),
        ],

        // initialValue: 0,
        onCanceled: () {},
        onSelected: (value) async {
          if (value == 1) {
            currentUser.blockedUsers.add(widget.user.id);
            await Get.find<ChatServices>().deleteConversation(widget.user.id);

            await Get.find<FirestoreServices>().updateUser(currentUser);
            Get.back();
          }
          if (value == 2) {
            await Get.find<ChatServices>()
                .clearConvo(widget.user.id, currentUser.id);
            setState(() {});
            // Get.back();
          }
        },
        icon: Icon(
          Remix.more_line,
          color: MyColors.primary,
          size: 4.h,
        ),
        offset: const Offset(0, 50),
      );
  bool isDone = false;
  @override
  Widget build(BuildContext context) => Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      bottomNavigationBar: SizedBox(
        child: Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 1.3.h,
                left: 3.w),
            child: SafeArea(
              top: false,
              child: isDone
                  ? Container(
                      height: 12.h,
                      color: Colors.white,
                      child: Column(children: [
                        SizedBox(
                            width: double.infinity,
                            height: 1.0,
                            child: Divider(
                                color: Colors.grey[300], thickness: 1.0)),
                        SizedBox(height: 2.h),
                        text_widget("Message request",
                            fontSize: 17.sp, fontWeight: FontWeight.w600),
                        SizedBox(height: 1.h),
                        SizedBox(
                          width: 75.w,
                          child: text_widget(
                              "You can send more messages after your message request has been accepted.",
                              fontSize: 15.sp,
                              maxline: 3,
                              color: Colors.grey[600],
                              textAlign: TextAlign.center,
                              fontWeight: FontWeight.w400),
                        ),
                        SizedBox(height: 1.h),
                      ]),
                    )
                  : (messageCount == 1 &&
                          firstSenderId == currentUser.id &&
                          !widget.user.msgFriends.contains(currentUser.id))
                      ? Container(
                          height: 12.h,
                          color: Colors.white,
                          child: Column(children: [
                            SizedBox(
                                width: double.infinity,
                                height: 1.0,
                                child: Divider(
                                    color: Colors.grey[300], thickness: 1.0)),
                            SizedBox(
                              height: 2.h,
                            ),
                            text_widget("Message request",
                                fontSize: 17.sp, fontWeight: FontWeight.w600),
                            SizedBox(height: 1.h),
                            SizedBox(
                              width: 75.w,
                              child: text_widget(
                                  "You can send more messages after your message request has been accepted.",
                                  fontSize: 15.sp,
                                  maxline: 3,
                                  color: Colors.grey[600],
                                  textAlign: TextAlign.center,
                                  fontWeight: FontWeight.w400),
                            ),
                            SizedBox(height: 1.h),
                          ]),
                        )
                      : messageCount == 1 &&
                              firstSenderId != currentUser.id &&
                              !currentUser.msgFriends.contains(widget.user.id)
                          ? Container(
                              height: 15.h,
                              color: Colors.white,
                              child: Column(children: [
                                SizedBox(
                                    width: double.infinity,
                                    height: 1.0,
                                    child: Divider(
                                        color: Colors.grey[300],
                                        thickness: 1.0)),
                                SizedBox(
                                  height: 2.h,
                                ),
                                text_widget("Message request",
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.w600),
                                SizedBox(height: 1.h),
                                SizedBox(
                                  width: 75.w,
                                  child: text_widget(
                                      "New message request from ${widget.user.name}",
                                      fontSize: 15.sp,
                                      maxline: 3,
                                      color: Colors.grey[600],
                                      textAlign: TextAlign.center,
                                      fontWeight: FontWeight.w400),
                                ),
                                SizedBox(height: 1.h),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    gradientButton("Decline",
                                        font: 15, txtColor: MyColors.white,
                                        ontap: () async {
                                      await Get.find<ChatServices>()
                                          .deleteConversation(widget.user.id);
                                      Get.back();
                                    },
                                        isGrediant: false,
                                        width: 40,
                                        radius: BorderRadius.circular(10),
                                        height: 4.5,
                                        isColor: true,
                                        clr: Colors.red),
                                    gradientButton("Accept".tr,
                                        font: 15, txtColor: MyColors.white,
                                        ontap: () async {
                                      currentUser.msgFriends
                                          .add(widget.user.id);
                                      await Get.find<FirestoreServices>()
                                          .updateUser(currentUser);
                                      await getCount();
                                      setState(() {});
                                    },
                                        isGrediant: false,
                                        width: 40,
                                        radius: BorderRadius.circular(10),
                                        height: 4.5,
                                        isColor: true,
                                        clr: MyColors.primary),
                                  ],
                                ),
                              ]),
                            )
                          : Row(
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
                                        contentPadding:
                                            const EdgeInsets.symmetric(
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
                                                        source: ImageSource
                                                            .gallery);
                                                if (image != null) {
                                                  proImage = File(image.path);
                                                }

                                                if (proImage != null) {
                                                  EasyLoading.show();
                                                  MessageModel message =
                                                      MessageModel();
                                                  message.message =
                                                      await uploadPic(
                                                          proImage!);
                                                  if (message.message ==
                                                      'nil') {
                                                    EasyLoading.dismiss();
                                                    EasyLoading.showInfo(
                                                        'Error occurred',
                                                        duration:
                                                            const Duration(
                                                                seconds: 2));
                                                  } else {
                                                    message.type = 3;
                                                    message.ownerId =
                                                        currentUser.id;
                                                    message.isRead = false;
                                                    message.receiverId =
                                                        widget.user.id;
                                                    if (!currentUser.msgFriends
                                                        .contains(
                                                            widget.user.id)) {
                                                      currentUser.msgFriends
                                                          .add(widget.user.id);
                                                      await Get.find<
                                                              FirestoreServices>()
                                                          .updateUser(
                                                              currentUser);
                                                    }
                                                    message.ownerImage =
                                                        currentUser
                                                            .profileImage;
                                                    if (messageCount == 0) {
                                                      isDone = true;
                                                      setState(() {});
                                                    }
                                                    Get.find<ChatServices>()
                                                        .sendMessage(
                                                            widget.user,
                                                            message);
                                                    // NotificationModel notification =
                                                    //     NotificationModel();
                                                    // notification.id =
                                                    //     FirebaseFirestore.instance
                                                    //         .collection(
                                                    //             'notifications')
                                                    //         .doc()
                                                    //         .id;
                                                    // notification.receiverId =
                                                    //     widget.user.id;
                                                    // notification.userId =
                                                    //     currentUser.id;
                                                    // notification.userImg =
                                                    //     currentUser.profileImage;
                                                    // notification.title =
                                                    //     '${currentUser.name} sent you a message.';
                                                    // notification.userName =
                                                    //     currentUser.name;
                                                    // notification.additionalId =
                                                    //     widget.user.id;
                                                    // notification.type = 2;
                                                    // notification.body =
                                                    //     "sent an image";
                                                    // await Get.find<
                                                    //         FirestoreServices>()
                                                    //     .setNotification(
                                                    //         notification);

                                                    cont.text = '';
                                                    EasyLoading.dismiss();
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
                                            color: Colors.black54,
                                            fontSize: 15.sp),
                                      )),
                                ),
                                SizedBox(width: 2.w),
                                InkWell(
                                  onTap: () async {
                                    if (cont.text != "") {
                                      MessageModel message = MessageModel();
                                      message.message = cont.text;
                                      message.ownerId = currentUser.id;
                                      message.receiverId = widget.user.id;
                                      message.ownerImage =
                                          currentUser.profileImage;
                                      message.isRead = false;
                                      if (!currentUser.msgFriends
                                          .contains(widget.user.id)) {
                                        currentUser.msgFriends
                                            .add(widget.user.id);
                                        await Get.find<FirestoreServices>()
                                            .updateUser(currentUser);
                                      }
                                      if (messageCount == 0) {
                                        isDone = true;
                                        setState(() {});
                                      }
                                      Get.find<ChatServices>()
                                          .sendMessage(widget.user, message);

                                      // NotificationModel notification =
                                      //     NotificationModel();
                                      // notification.id = FirebaseFirestore.instance
                                      //     .collection('notifications')
                                      //     .doc()
                                      //     .id;
                                      // notification.receiverId = widget.user.id;
                                      // notification.userId = currentUser.id;
                                      // notification.userImg =
                                      //     currentUser.profileImage;
                                      // notification.title =
                                      //     '${currentUser.name} sent you a message.';
                                      // notification.userName = currentUser.name;
                                      // notification.additionalId = widget.user.id;
                                      // if (!currentUser.msgFriends
                                      //     .contains(widget.user.id)) {
                                      //   currentUser.msgFriends.add(widget.user.id);
                                      //   await Get.find<FirestoreServices>()
                                      //       .updateUser(currentUser);
                                      // }
                                      // notification.type = 2;
                                      // notification.body = message.message;
                                      // await Get.find<FirestoreServices>()
                                      //     .setNotification(notification);

                                      cont.text = '';
                                      setState(() {});
                                    }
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Row(
                children: [
                  onPress(
                      ontap: () {
                        Get.back();
                      },
                      child: Image.asset("assets/icons/back.png", height: 2.h)),
                  SizedBox(width: 5.w),
                  widget.user.profileImage == ''
                      ? onPress(
                          ontap: () {
                            Get.to(ViewCard(
                              user: widget.user,
                            ));
                          },
                          child: CircleAvatar(
                            radius: 2.4.h,
                            backgroundImage:
                                const AssetImage("assets/images/img.png"),
                          ))
                      : onPress(
                          ontap: () {
                            Get.to(ViewCard(
                              user: widget.user,
                            ));
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: FancyShimmerImage(
                              imageUrl: widget.user.profileImage,
                              height: 5.h,
                              width: 5.h,
                            ),
                          )),
                  SizedBox(width: 3.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      onPress(
                          ontap: () {
                            Get.to(ViewCard(
                              user: widget.user,
                            ));
                          },
                          child: text_widget(
                            widget.user.name,
                            fontWeight: FontWeight.w600,
                          )),
                      SizedBox(height: 0.1.h),
                      StreamBuilder(
                          stream: FirebaseFirestore.instance
                              .collection('users')
                              .doc(widget.user.id)
                              .snapshots(),
                          builder:
                              (BuildContext context, AsyncSnapshot snapshot) {
                            bool live = false;
                            switch (snapshot.connectionState) {
                              case ConnectionState.active:
                                if (snapshot.hasError) {
                                  live = false;
                                } else {
                                  if (snapshot.hasData) {
                                    var data2 = snapshot.data.data();
                                    live = data2['online'] ?? false;
                                  } else {
                                    live = false;
                                  }
                                }
                                break;
                              default:
                                live = false;
                                break;
                            }
                            return text_widget(
                              live ? "Online" : 'Offline',
                              fontSize: 13.sp,
                              color:
                                  live ? const Color(0xff34C759) : Colors.grey,
                              fontWeight: FontWeight.w600,
                            );
                          }),
                    ],
                  ),
                  const Spacer(),
                  myPop()
                ],
              ),
            ),
            Expanded(
                child: GestureDetector(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                    },
                    child: PaginateFirestore(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        key: const Key(''),
                        onEmpty: Padding(
                            padding: EdgeInsets.only(bottom: 30.h),
                            child: Text("",
                                style: GoogleFonts.abel(
                                    color: Colors.white,
                                    fontSize: 18,
                                    wordSpacing: 1.5,
                                    letterSpacing: .5))),
                        initialLoader: Padding(
                            padding: EdgeInsets.only(bottom: 45.h),
                            child: const Center(
                                child: CircularProgressIndicator(
                                    color: Colors.black, strokeWidth: 2))),
                        itemBuilder: (context, documentSnapshots, index) {
                          if (documentSnapshots[index].exists) {
                            Map<String, dynamic> data = documentSnapshots[index]
                                .data() as Map<String, dynamic>;
                            MessageModel message = MessageModel();
                            message = MessageModel.toModel(data);

                            return message.ownerId == currentUser.id
                                ? Bubble(message, currentUser.name)
                                : Bubble2(message, widget.user.name);
                          } else {
                            print('kk');
                            return Container();
                          }
                        },
                        reverse: true,
                        query: Get.find<ChatServices>()
                            .getFriendMessages(widget.user.id),
                        itemBuilderType: PaginateBuilderType.listView,
                        isLive: true)))
          ],
        ),
      ));
}

Future<String> uploadPic(File image) async {
  String link = "";
  try {
    Reference ref = FirebaseStorage.instance
        .ref()
        .child("messages/${currentUser.id}/${DateTime.now()}");
    UploadTask uploadTask = ref.putFile(image);
    var res = await uploadTask;
    link = await res.ref.getDownloadURL();
    return link;
  } catch (_) {
    print(_);
    return 'nil';
  }
}

File? proImage;
