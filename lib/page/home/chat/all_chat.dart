import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paginate_firestore/paginate_firestore.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/group.dart';
import 'package:traveler/models/post.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/home/chat/chat_page.dart';
import 'package:traveler/page/home/chat/chat_widgets.dart';
import 'package:traveler/page/home/chat/group_chat.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';
import 'package:traveler/services/chatServices.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/chat_sys.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/pop.dart';
import 'package:traveler/widgets/txt_field.dart';
import 'package:traveler/widgets/txt_widget.dart';

class AllChats extends StatefulWidget {
  int current1;
  AllChats(this.current1, {Key? key}) : super(key: key);

  @override
  State<AllChats> createState() => _AllChatsState();
}

class _AllChatsState extends State<AllChats> {
  int current = 0;
  String? groupType;
  String? groupLanguage;
  String? groupCountry;
  TextEditingController searchKey = TextEditingController();
  TextEditingController searchGroup = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  onPress(
                      ontap: () {
                        Get.find<MyDrawerController>().toggleDrawer();
                      },
                      child: Image.asset(
                        "assets/icons/draw.png",
                        height: 2.h,
                      )),
                  const Spacer(),
                  text_widget("Community",
                      color: Colors.black,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600)
                ]),
                SizedBox(height: 3.h),
                mainHead(),
                widget.current1 == 0 ? const SizedBox() : SizedBox(height: 2.h),
                widget.current1 == 1
                    ? chatsHead()
                    : widget.current1 == 2
                        ? groupsHead()
                        : const SizedBox(),
                searchHead(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Column searchHead(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.current1 == 0 ? const SizedBox() : SizedBox(height: 1.h),
        widget.current1 == 0
            ? const SizedBox()
            : widget.current1 == 1
                ? SizedBox(
                    width: 90.w,
                    child: textFieldWithPrefixSuffuxIconAndHintText(
                      "Search here...".tr,
                      controller: searchKey,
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
                  )
                : textFieldWithPrefixSuffuxIconAndHintText("Search here",
                    controller: searchGroup, onChanged: (p0) {
                    groupCountry = null;
                    groupLanguage = null;
                    groupType = null;
                    setState(() {});
                  },
                    fillColor: const Color(0xffF8F9FB),
                    mainTxtColor: Colors.black,
                    radius: 40,
                    hintColor: MyColors.grey,
                    bColor: Colors.transparent,
                    prefixIcon: "assets/icons/ss1.png",
                    isPrefix: true,
                    iconColor: MyColors.primary),
        SizedBox(height: 2.h),
        widget.current1 == 2
            ? groups(context)
            : widget.current1 == 0
                ? post()
                : chats(context),
      ],
    );
  }

  Column groupsHead() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: onPress(
                ontap: () {
                  setState(() {
                    current = 0;
                  });
                },
                child: SizedBox(
                  height: 3.h,
                  child: Center(
                    child: text_widget("My Groups",
                        color: current == 0 ? MyColors.primary : Colors.black,
                        fontSize: 13.sp,
                        fontWeight:
                            current == 0 ? FontWeight.w600 : FontWeight.w500),
                  ),
                ),
              ),
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: onPress(
                  ontap: () {
                    setState(() {
                      current = 1;
                    });
                  },
                  child: Container(
                      // height: 4.5.h,
                      child:
                          selectPopupGroup(groupType ?? "Type", type, (value) {
                    setState(() {
                      groupType = value;
                      print(selectedLanguage);
                    });
                  }))),

              // selectPopupGroup("Type", type))),
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: onPress(
                ontap: () {
                  setState(() {
                    current = 2;
                  });
                },
                child: selectPopupGroup(groupLanguage ?? "Language", language,
                    (value) {
                  setState(() {
                    groupLanguage = value;
                  });
                }),
              ),
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: onPress(
                  ontap: () {
                    setState(() {
                      current = 3;
                    });
                  },
                  child: selectPopupGroup(groupCountry ?? "Country", country,
                      (value) {
                    setState(() {
                      groupCountry = value;
                    });
                  })),
              // selectPopupGroup("Country", country)),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Divider(
                color: current == 0 ? MyColors.primary : Colors.transparent,
                thickness: 1.5,
              ),
            ),
            Expanded(
              flex: 3,
              child: Divider(
                color: MyColors.primary.withOpacity(0.2),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Stack chatsHead() {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomCenter,
      children: [
        Row(
          children: [
            Expanded(
                child: onPress(
                    ontap: () {
                      setState(() {
                        current = 0;
                      });
                    },
                    child: Column(children: [
                      text_widget("All",
                          color: current == 0 ? MyColors.primary : Colors.black,
                          fontSize: 14.4.sp,
                          fontWeight:
                              current == 0 ? FontWeight.w600 : FontWeight.w500),
                      SizedBox(height: 1.h),
                      Divider(
                          color: current == 0
                              ? MyColors.primary
                              : Colors.transparent,
                          thickness: 1.5)
                    ]))),
            SizedBox(width: 2.w),
            Expanded(
              child: onPress(
                ontap: () {
                  setState(() {
                    current = 1;
                  });
                },
                child: Column(
                  children: [
                    text_widget("Unread",
                        color: current == 1 ? MyColors.primary : Colors.black,
                        fontSize: 14.4.sp,
                        fontWeight:
                            current == 1 ? FontWeight.w600 : FontWeight.w500),
                    SizedBox(height: 1.h),
                    Divider(
                      color:
                          current == 1 ? MyColors.primary : Colors.transparent,
                      thickness: 1.5,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: onPress(
                ontap: () {
                  setState(() {
                    current = 3;
                  });
                },
                child: Column(
                  children: [
                    Stack(
                      children: [
                        text_widget("Requests",
                            color:
                                current == 3 ? MyColors.primary : Colors.black,
                            fontSize: 14.4.sp,
                            fontWeight: current == 3
                                ? FontWeight.w600
                                : FontWeight.w500),
                        // Positioned(
                        //     right: -10,
                        //     top: 0,
                        //     child: CircleAvatar(
                        //       radius: .3.h,
                        //       backgroundColor: Colors.red,
                        //     ))
                      ],
                    ),
                    SizedBox(height: 1.h),
                    Divider(
                      color:
                          current == 3 ? MyColors.primary : Colors.transparent,
                      thickness: 1.5,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Divider(color: MyColors.primary.withOpacity(0.2)),
      ],
    );
  }

  Row mainHead() {
    return Row(children: [
      ...List.generate(3, (index) {
        return Expanded(
            child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                child: onPress(
                    ontap: () {
                      setState(() {
                        widget.current1 = index;
                      });
                    },
                    child: Stack(
                      children: [
                        Container(
                            decoration: BoxDecoration(
                                color: widget.current1 == index
                                    ? MyColors.primary
                                    : const Color(0xffF3F3F3),
                                borderRadius: BorderRadius.circular(40)),
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 29.0, vertical: 10),
                                child: Center(
                                    child: text_widget(
                                        index == 0
                                            ? "Feed"
                                            : index == 1
                                                ? "Chats"
                                                : "Groups",
                                        fontSize: 14.sp,
                                        color: widget.current1 == index
                                            ? Colors.white
                                            : Colors.black,
                                        fontWeight: widget.current1 == index
                                            ? FontWeight.bold
                                            : FontWeight.w600)))),
                        if (index == 1)
                          Positioned.fill(
                              right: 1.w,
                              top: .3.h,
                              child: Align(
                                  alignment: Alignment.topRight,
                                  child: StreamBuilder(
                                    stream: FirebaseFirestore.instance
                                        .collection('users')
                                        .doc(currentUser.id)
                                        .collection('chat')
                                        .where('isRead', isEqualTo: false)
                                        .snapshots(),
                                    builder: (context, AsyncSnapshot snapshot) {
                                      if (!snapshot.hasData) {
                                        return SizedBox(
                                            height: .5.h,
                                            width: .5.h,
                                            child:
                                                const CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                    color: Colors.black));
                                      }
                                      List temp = snapshot.data.docs;
                                      if (temp.isEmpty) {
                                        return Container();
                                      }
                                      return CircleAvatar(
                                        radius: .3.h,
                                        backgroundColor: Colors.red,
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
                    ))));
      })
    ]);
  }

  chats(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
            height: 54.h,
            child: PaginateFirestore(
                onEmpty: Center(
                  child: text_widget('No chats found',
                      fontSize: 16.sp, fontWeight: FontWeight.w400),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                key: Key(current.toString()),
                initialLoader: Padding(
                    padding: EdgeInsets.only(bottom: 45.h),
                    child: const Center(
                        child: CircularProgressIndicator(
                            color: Colors.black, strokeWidth: 2))),
                itemBuilder: (context, documentSnapshots, index) {
                  if (documentSnapshots[index].exists) {
                    Map<String, dynamic> data =
                        documentSnapshots[index].data() as Map<String, dynamic>;

                    // Extract ownerId & receiverId
                    String ownerId = data['ownerId'];
                    String receiverId = data['receiverId'];

                    // Determine if the chat belongs to a friend
                    bool isFriend = currentUser.msgFriends.contains(
                        currentUser.id == receiverId ? ownerId : receiverId);

                    // If "All" tab, show only friends' chats + own chats (excluding Requests)
                    if (current == 0) {
                      if (isFriend || ownerId == currentUser.id) {
                        return friendConvoWidget(data);
                      }
                    }

                    // If "Unread" tab, show unread chats (excluding Requests)
                    else if (current == 1) {
                      if (data['isRead'] == false &&
                          currentUser.id != data['ownerId']) {
                        if (isFriend) {
                          return friendConvoWidget(data);
                        }
                      }
                    }

                    // If "Requests" tab, show only non-friends' chats
                    else if (current == 3) {
                      if (!isFriend) {
                        return convoWidget(data);
                      }
                    }
                  }
                  return const SizedBox(); // Empty if no matching conditions
                },
                query: searchKey.text != ''
                    ? Get.find<ChatServices>()
                        .searchFriend(searchKey.text.toLowerCase())
                    : Get.find<ChatServices>().conversation(),
                itemBuilderType: PaginateBuilderType.listView,
                isLive: true)),
        Positioned(
          bottom: 10,
          right: 10,
          child: Align(
            alignment: Alignment.bottomRight,
            child: Center(
                child: InkWell(
              onTap: () {
                showDialog(
                    useSafeArea: false,
                    context: context,
                    barrierDismissible: true,
                    barrierColor: Colors.grey.withOpacity(0.6),
                    builder: (context) => const StartChat());
              },
              child: CircleAvatar(
                radius: 3.h,
                backgroundColor: MyColors.primary,
                child: Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 3.h,
                ),
              ),
            )),
          ),
        )
      ],
    );
  }

  Padding friendConvoWidget(Map<String, dynamic> data) {
    bool read = data['isRead'] == false && currentUser.id != data['ownerId'];
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: () async {
          print(read);
          if (read) {
            try {
              // Update Firestore only if the message was unread

              await FirebaseFirestore.instance
                  .collection('users')
                  .doc(currentUser.id)
                  .collection("chat")
                  .doc(data['ownerId'])
                  .set({'isRead': true}, SetOptions(merge: true));
            } catch (e) {
              print("Error updating isRead: $e");
            }
          }

          UserModel friendUser = UserModel()
            ..id = currentUser.id == data['ownerId']
                ? data['receiverId']
                : data['ownerId']
            ..profileImage = data['profileImage']
            ..name = data['userName'];

          friendUser =
              (await Get.find<FirestoreServices>().getUser(friendUser.id)) ??
                  UserModel();
          Get.to(UserChatPage(friendUser));
        },
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white30,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(1.0),
                child: Row(
                  children: [
                    data['profileImage'] == ''
                        ? CircleAvatar(
                            radius: 2.2.h,
                            backgroundColor: MyColors.primary,
                            child: const Icon(Icons.person),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: FancyShimmerImage(
                              imageUrl: data['profileImage'],
                              height: 4.4.h,
                              width: 4.4.h,
                            ),
                          ),
                    SizedBox(width: 4.w),
                    Expanded(
                        child: Column(
                      children: [
                        Row(
                          children: [
                            text_widget(
                              data['userName'].toString(),
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            const Spacer(),
                            text_widget(
                              timeago
                                  .format(data['creationDate'].toDate(),
                                      locale: 'en_short')
                                  .replaceAll('~', ''),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                        SizedBox(height: 0.5.h),
                        Row(
                          children: [
                            SizedBox(
                              width: 66.w,
                              child: text_widget(
                                data['message'].toString().contains('https://')
                                    ? 'Image'
                                    : data['message'].toString(),
                                fontSize: 13.5.sp,
                                maxline: 2,
                                color: const Color(0xff8F8F8F),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ))
                  ],
                ),
              ),
            ),
            read
                ? Positioned(
                    right: 0,
                    bottom: 4,
                    child: CircleAvatar(
                      radius: .4.h,
                      backgroundColor: Colors.red,
                    ))
                : const SizedBox()
          ],
        ),
      ),
    );
  }

  Padding convoWidget(Map<String, dynamic> data) {
    bool read = data['isRead'] == false && currentUser.id != data['ownerId'];

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: () async {
          if (read) {
            try {
              // Update Firestore only if the message was unread
              await FirebaseFirestore.instance
                  .collection('users')
                  .doc(currentUser.id)
                  .collection("chat")
                  .doc(data['ownerId'])
                  .set({'isRead': true}, SetOptions(merge: true));
            } catch (e) {
              print("Error updating isRead: $e");
            }
          }
          UserModel friendUser = UserModel()
            ..id = currentUser.id == data['ownerId']
                ? data['receiverId']
                : data['ownerId']
            ..profileImage = data['profileImage']
            ..name = data['userName'];

          friendUser =
              (await Get.find<FirestoreServices>().getUser(friendUser.id)) ??
                  UserModel();
          Get.to(UserChatPage(friendUser));
        },
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white30,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(1.0),
                child: Row(
                  children: [
                    data['profileImage'] == ''
                        ? CircleAvatar(
                            radius: 2.2.h,
                            backgroundColor: MyColors.primary,
                            child: const Icon(Icons.person),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: FancyShimmerImage(
                              imageUrl: data['profileImage'],
                              height: 4.4.h,
                              width: 4.4.h,
                            ),
                          ),
                    SizedBox(width: 4.w),
                    Expanded(
                        child: Column(
                      children: [
                        Row(
                          children: [
                            text_widget(
                              data['userName'].toString(),
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            const Spacer(),
                            text_widget(
                              timeago
                                  .format(data['creationDate'].toDate(),
                                      locale: 'en_short')
                                  .replaceAll('~', ''),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ],
                        ),
                        SizedBox(height: 0.5.h),
                        Row(
                          children: [
                            SizedBox(
                              width: 66.w,
                              child: text_widget(
                                data['message'].toString().contains('https://')
                                    ? 'Image'
                                    : data['message'].toString(),
                                fontSize: 13.5.sp,
                                maxline: 2,
                                color: const Color(0xff8F8F8F),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ))
                  ],
                ),
              ),
            ),
            read
                ? Positioned(
                    right: 0,
                    bottom: 4,
                    child: CircleAvatar(
                      radius: .4.h,
                      backgroundColor: Colors.red,
                    ))
                : const SizedBox()
          ],
        ),
      ),
    );
  }

  Column groups(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            SizedBox(
              height: 54.h,
              child: PaginateFirestore(
                  padding: EdgeInsets.zero,
                  key: Key(
                      searchGroup.text.toString() + widget.current1.toString()),
                  onEmpty: Container(),
                  // padding: EdgeInsets.only(bottom: 13.h),
                  itemBuilder: (context, documentSnapshots, index) {
                    print(currentUser.profileImage);
                    GroupModel data = GroupModel.toModel(
                        documentSnapshots[index].data()
                            as Map<String, dynamic>);
                    if (data.public ||
                        currentUser.groupsJoined.contains(data)) {
                      data.country; //country
                      data.groupFor; //type
                      data.language; //language
                      if ((groupType == null || data.groupFor == groupType) &&
                          (groupLanguage == null ||
                              data.language == groupLanguage) &&
                          (groupCountry == null ||
                              data.country == groupCountry)) {
                        return groupWidget(group: data);
                      } else if ((groupType == null) &&
                          (groupLanguage == null) &&
                          (groupCountry == null)) {
                        return groupWidget(group: data);
                      }
                      return const SizedBox();
                    } else {
                      return const SizedBox();
                    }
                  },
                  query: searchGroup.text.isNotEmpty
                      ? FirebaseFirestore.instance.collection('groups').where(
                          'searchParameter',
                          arrayContains: searchGroup.text.toLowerCase())
                      : FirebaseFirestore.instance
                          .collection('groups')
                          .orderBy('creationDate', descending: true),
                  itemBuilderType: PaginateBuilderType.listView,
                  isLive: true),
            ),
            Positioned(
              bottom: 10,
              right: 10,
              child: Align(
                alignment: Alignment.bottomRight,
                child: Center(
                    child: InkWell(
                  onTap: () {
                    showDialog(
                        useSafeArea: false,
                        context: context,
                        barrierDismissible: true,
                        barrierColor: Colors.grey.withOpacity(0.6),
                        builder: (context) => const AddGroup());
                  },
                  child: CircleAvatar(
                    radius: 3.h,
                    backgroundColor: MyColors.primary,
                    child: Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 3.h,
                    ),
                  ),
                )),
              ),
            )
          ],
        )
      ],
    );
  }

  Widget groupWidget({required GroupModel group}) {
    print(currentUser.id);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0xffCFCFCF),
            ),
            borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          text_widget(
                            group.groupName,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                      SizedBox(height: 0.5.h),
                      Row(
                        children: [
                          Expanded(
                            child: text_widget(group.description,
                                fontSize: 13.5.sp,
                                color: const Color(0xff787878),
                                maxline: 1),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: text_widget("Language:  ${group.language}",
                                fontSize: 13.5.sp,
                                color: const Color(0xff787878),
                                maxline: 1),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: text_widget("Group for:  ${group.groupFor}",
                                fontSize: 13.5.sp,
                                color: const Color(0xff787878),
                                maxline: 1),
                          ),
                        ],
                      ),
                      SizedBox(height: 1.5.h),
                      Row(
                        children: [
                          gradientButton(
                              (currentUser.id != group.ownerId &&
                                      !currentUser.groupsJoined
                                          .contains(group.id))
                                  ? "Join Community".tr
                                  : "See Group",
                              font: 13,
                              txtColor: MyColors.white, ontap: () async {
                            if ((currentUser.id != group.ownerId &&
                                !currentUser.groupsJoined.contains(group.id))) {
                              currentUser.groupsJoined.add(group.id);
                              await Get.find<FirestoreServices>()
                                  .updateUser(currentUser);
                              currentUser = (await Get.find<FirestoreServices>()
                                      .getUser(currentUser.id)) ??
                                  UserModel();
                              await Get.to(GroupChatPage(group: group));
                              setState(() {});
                            } else {
                              Get.to(GroupChatPage(group: group));
                            }
                          },
                              isGrediant: false,
                              width: 30,
                              radius: BorderRadius.circular(40),
                              height: 3,
                              isColor: true,
                              clr: !((currentUser.id != group.ownerId &&
                                      !currentUser.groupsJoined
                                          .contains(group.id)))
                                  ? MyColors.primary1
                                  : MyColors.primary),
                          const Spacer(),
                          currentUser.id == group.ownerId
                              ? InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          backgroundColor: Colors.white,
                                          title: const Text("Delete Group"),
                                          content: const Text(
                                              "Are you sure you want to delete this Group?"),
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
                                                  FirebaseFirestore.instance
                                                      .collection('groups')
                                                      .doc(group.id)
                                                      .delete();

                                                  Navigator.of(context).pop();
                                                },
                                                child: const Text("Delete",
                                                    style: TextStyle(
                                                        color: Colors.red))),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  child: const Icon(
                                    Remix.delete_bin_3_fill,
                                    color: Colors.red,
                                  ),
                                )
                              : const SizedBox()
                        ],
                      ),
                    ],
                  ))
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget post() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            SizedBox(
              height: 69.h,
              child: PaginateFirestore(
                  key: Key(
                      currentUser.id.toString() + widget.current1.toString()),
                  onEmpty: Container(),
                  // padding: EdgeInsets.only(bottom: 13.h),
                  itemBuilder: (context, documentSnapshots, index) {
                    PostModel data = PostModel.toModel(documentSnapshots[index]
                        .data() as Map<String, dynamic>);

                    if (currentUser.blockedUsers.contains(data.userId)) {
                      return Container();
                    }
                    if (!data.public &&
                        !currentUser.friends.contains(data.userId) &&
                        data.userId != currentUser.id) {
                      return Container();
                    } else {
                      return PostWidget(post: data);
                    }
                  },
                  query: FirebaseFirestore.instance
                      .collection('posts')
                      .orderBy('creationDate', descending: true),
                  itemBuilderType: PaginateBuilderType.listView,
                  isLive: true),
            ),
            Positioned(
              bottom: 10,
              right: 10,
              child: Align(
                alignment: Alignment.bottomRight,
                child: Center(
                    child: InkWell(
                  onTap: () {
                    Get.to(const AddPost());
                    // showDialog(
                    //     useSafeArea: false,
                    //     context: context,
                    //     barrierDismissible: true,
                    //     barrierColor: Colors.grey.withOpacity(0.8),
                    //     builder: (context) => const AddPost());
                  },
                  child: CircleAvatar(
                    radius: 3.h,
                    backgroundColor: MyColors.primary,
                    child: Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 3.h,
                    ),
                  ),
                )),
              ),
            )
          ],
        ),
      ],
    );
  }
}
