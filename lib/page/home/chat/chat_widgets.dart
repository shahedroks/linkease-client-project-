import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/notification.dart';
import 'package:traveler/models/post.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/home/screens/profile_page.dart';
import 'package:traveler/page/home/screens/view_card.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/customImage.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_field.dart';
import 'package:traveler/widgets/txt_widget.dart';

class PostWidget extends StatefulWidget {
  final PostModel post;

  const PostWidget({Key? key, required this.post}) : super(key: key);

  @override
  _PostWidgetState createState() => _PostWidgetState();
}

class _PostWidgetState extends State<PostWidget> {
  int likes = 0;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.post.likes; // Assuming `likes` exists in your `PostModel`
  }

  void openCommentSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return CommentBottomSheet(post: widget.post);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        // color: Color(0xffF3F3F3),
        borderRadius: BorderRadiusDirectional.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 1.5.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0.0),
            child: Row(
              children: [
                InkWell(
                  onTap: () async {
                    UserModel? user;
                    user = await Get.find<FirestoreServices>()
                            .getUser(widget.post.userId) ??
                        UserModel();
                    if (user.id != currentUser.id) {
                      Get.to(ViewCard(user: user));
                    } else {
                      Get.to(const ProfilePage(
                        isBack: true,
                      ));
                    }
                  },
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: FancyShimmerImage(
                          imageUrl: widget.post.userImage,
                          height: 4.h,
                          width: 4.h,
                          boxFit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 2.w),
                      text_widget(widget.post.userName,
                          fontSize: 14.sp, fontWeight: FontWeight.w600),
                    ],
                  ),
                ),
                const Spacer(),
                text_widget(
                    timeago.format(widget.post.creationDate,
                        locale: 'en_short'),
                    fontSize: 12.sp,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500),
                widget.post.userId != currentUser.id
                    ? const SizedBox.shrink()
                    : PopupMenuButton<int>(
                        color: const Color(0xffF9F8F8),
                        padding: const EdgeInsets.all(0),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 1,
                            child: text_widget("Delete Post",
                                fontWeight: FontWeight.w300, fontSize: 15.sp),
                          ),
                        ],

                        // initialValue: 0,
                        onCanceled: () {},
                        onSelected: (value) async {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                backgroundColor: Colors.white,
                                title: const Text("Delete Post"),
                                content: const Text(
                                    "Are you sure you want to delete this post?"),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(context).pop(),
                                    child: const Text(
                                      "Cancel",
                                      style: TextStyle(color: Colors.black),
                                    ),
                                  ),
                                  TextButton(
                                      onPressed: () async {
                                        FirebaseFirestore.instance
                                            .collection('posts')
                                            .doc(widget.post.id)
                                            .delete();

                                        Navigator.of(context).pop();
                                      },
                                      child: const Text("Delete",
                                          style: TextStyle(color: Colors.red))),
                                ],
                              );
                            },
                          );
                        },
                        icon: Icon(
                          Remix.more_line,
                          color: MyColors.primary,
                          size: 2.h,
                        ),
                        offset: const Offset(0, 50),
                      )
              ],
            ),
          ),
          SizedBox(height: 1.h),
          widget.post.postImage != ""
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        Get.to(FullScreen(widget.post.postImage));
                      },
                      onDoubleTap: () async {
                        widget.post.postLikes.contains(currentUser.id)
                            ? widget.post.postLikes.remove(currentUser.id)
                            : widget.post.postLikes.add(currentUser.id);
                        await FirebaseFirestore.instance
                            .collection('posts')
                            .doc(widget.post.id)
                            .set(widget.post.toJSON(), SetOptions(merge: true));
                        setState(() {});
                      },
                      child: FancyShimmerImage(
                        imageUrl: widget.post.postImage,
                        height: Get.width,
                        boxFit: BoxFit.cover,
                        width: Get.width,
                      ),
                    ),
                  ],
                )
              : onPress(
                  ontap: () async {
                    UserModel? user;
                    user = await Get.find<FirestoreServices>()
                            .getUser(widget.post.userId) ??
                        UserModel();
                    if (user.id != currentUser.id) {
                      Get.to(ViewCard(user: user));
                    } else {
                      Get.to(const ProfilePage(
                        isBack: true,
                      ));
                    }
                  },
                  child: ExpandableText(
                    username: widget.post.userName,
                    description:
                        widget.post.description, // Repeating for long text
                  )),
          SizedBox(height: 1.5.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0.0),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () async {
                    if (!widget.post.postLikes.contains(currentUser.id)) {
                      widget.post.postLikes.add(currentUser.id);
                      if (widget.post.userId != currentUser.id) {
                        NotificationModel notification = NotificationModel();
                        notification.id = FirebaseFirestore.instance
                            .collection('notifications')
                            .doc()
                            .id;
                        notification.receiverId = widget.post.userId;
                        notification.userId = currentUser.id;
                        notification.userImg = currentUser.profileImage;
                        notification.title =
                            '${currentUser.name} liked your post';
                        notification.userName = currentUser.name;
                        notification.additionalId = widget.post.id;
                        notification.type = 4;
                        notification.body =
                            '${currentUser.name} liked your post.';
                        await Get.find<FirestoreServices>()
                            .setNotification(notification);
                      }
                    } else {
                      widget.post.postLikes.remove(currentUser.id);
                    }
                    await FirebaseFirestore.instance
                        .collection('posts')
                        .doc(widget.post.id)
                        .set(widget.post.toJSON(), SetOptions(merge: true));
                    setState(() {});
                    await FirebaseFirestore.instance
                        .collection('posts')
                        .doc(widget.post.id)
                        .set(widget.post.toJSON(), SetOptions(merge: true));
                  },
                  child: Icon(
                    widget.post.postLikes.contains(currentUser.id)
                        ? Remix.heart_fill
                        : Remix.heart_line,
                    color: widget.post.postLikes.contains(currentUser.id)
                        ? Colors.red
                        : MyColors.primary,
                    size: 2.7.h,
                  ),
                ),
                SizedBox(width: 1.4.w),
                text_widget("${widget.post.postLikes.length}",
                    fontSize: 14.sp,
                    color: MyColors.primary,
                    fontWeight: FontWeight.w600),
                SizedBox(width: 3.5.w),
                GestureDetector(
                  onTap: openCommentSheet,
                  child: Image.asset("assets/icons/chat.png", height: 2.2.h),
                ),
                SizedBox(width: 1.4.w),
                text_widget("${widget.post.comments.length}",
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
              ],
            ),
          ),
          widget.post.postImage == ""
              ? const SizedBox()
              : widget.post.description == ''
                  ? const SizedBox()
                  : SizedBox(height: 1.h),
          widget.post.postImage == ""
              ? const SizedBox()
              : widget.post.description == ''
                  ? const SizedBox()
                  : onPress(
                      ontap: () async {
                        UserModel? user;
                        user = await Get.find<FirestoreServices>()
                                .getUser(widget.post.userId) ??
                            UserModel();
                        if (user.id != currentUser.id) {
                          Get.to(ViewCard(user: user));
                        } else {
                          Get.to(const ProfilePage(
                            isBack: true,
                          ));
                        }
                      },
                      child: ExpandableText(
                          username: widget.post.userName,
                          description: widget.post.description),
                    ),
          Divider(color: Colors.grey.shade300),
        ],
      ),
    );
  }
}

class ExpandableText extends StatefulWidget {
  final String username;
  final String description;

  const ExpandableText({
    Key? key,
    required this.username,
    required this.description,
  }) : super(key: key);

  @override
  _ExpandableTextState createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool isExpanded = false;
  bool showSeeMore = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textSpan = TextSpan(
          text: "@${widget.username.removeAllWhitespace} ",
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
          children: [
            TextSpan(
              text: widget.description,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        );

        final textPainter = TextPainter(
          text: textSpan,
          maxLines: 2,
          textDirection: TextDirection.ltr,
        );

        textPainter.layout(maxWidth: constraints.maxWidth);

        // If text exceeds 2 lines, show "See More"
        if (textPainter.didExceedMaxLines && !showSeeMore) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            setState(() {
              showSeeMore = true;
            });
          });
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "@${widget.username.removeAllWhitespace} ",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text: isExpanded || !showSeeMore
                        ? widget.description
                        : "${widget.description.substring(0, widget.description.length > 90 ? 90 : widget.description.length)}...",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            if (showSeeMore)
              GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Text(
                  isExpanded ? "See Less" : "See More",
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class CommentBottomSheet extends StatefulWidget {
  final PostModel post;

  const CommentBottomSheet({Key? key, required this.post}) : super(key: key);

  @override
  State<CommentBottomSheet> createState() => _CommentBottomSheetState();
}

class _CommentBottomSheetState extends State<CommentBottomSheet> {
  final TextEditingController commentController = TextEditingController();

  @override
  void dispose() {
    commentController.dispose(); // Good practice
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets, // Adjust for the keyboard
      child: Container(
        height: 50.h,
        color: Colors.white,
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Comments",
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 2.h),
            Expanded(
              child: ListView.builder(
                itemCount: widget.post.comments.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final comment = widget.post.comments[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(comment.userImage),
                    ),
                    title: Text(comment.userName),
                    subtitle: Text(comment.text),
                  );
                },
              ),
            ),
            SizedBox(height: 2.h),
            Row(
              children: [
                Expanded(
                  child: textFieldWithPrefixSuffuxIconAndHintText(
                    "Write comment here".tr,
                    controller: commentController,
                    fillColor: Colors.white,
                    mainTxtColor: Colors.black,
                    obsecure: false,
                    radius: 10,
                    hintColor: const Color(0xff1E1E1E),
                    isSuffix: false,
                    suffixIcon: "assets/icons/se.png",
                    bColor: const Color(0xffDFDFDF),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  icon: Image.asset('assets/icons/se.png',
                      height: 3.h, color: MyColors.primary),
                  onPressed: () async {
                    if (commentController.text.isNotEmpty) {
                      CommentModel commentModel = CommentModel();
                      commentModel.userName = currentUser.name;
                      commentModel.userImage = currentUser.profileImage;
                      commentModel.text = commentController.text;
                      widget.post.comments.add(commentModel);

                      await FirebaseFirestore.instance
                          .collection('posts')
                          .doc(widget.post.id)
                          .set(widget.post.toJSON(), SetOptions(merge: true));

                      if (widget.post.userId != currentUser.id) {
                        NotificationModel notification = NotificationModel();
                        notification.id = FirebaseFirestore.instance
                            .collection('notifications')
                            .doc()
                            .id;
                        notification.receiverId = widget.post.userId;
                        notification.userId = currentUser.id;
                        notification.userImg = currentUser.profileImage;
                        notification.title =
                            '${currentUser.name} commented on your post';
                        notification.userName = currentUser.name;
                        notification.additionalId = widget.post.id;
                        notification.type = 4;
                        notification.body = commentModel.text;

                        await Get.find<FirestoreServices>()
                            .setNotification(notification);
                      }
                      commentController.clear();
                      Navigator.pop(context);
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
