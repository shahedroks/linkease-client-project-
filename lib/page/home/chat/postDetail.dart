import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/notification.dart';
import 'package:traveler/models/post.dart';
import 'package:traveler/page/home/chat/all_chat.dart';
import 'package:traveler/page/home/chat/chat_widgets.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/ontap.dart';

class PostDetailScreen extends StatefulWidget {
  final PostModel post;

  const PostDetailScreen({Key? key, required this.post}) : super(key: key);

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final TextEditingController commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: onPress(
          ontap: () {
            Get.back();
          },
          child: Icon(
            Icons.arrow_back,
            size: 2.5.h,
          ),
        ),
        title: Text("Post Details",
            style: TextStyle(fontWeight: FontWeight.normal, fontSize: 17.sp)),
        centerTitle: true,
      ),
      body: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// **Post Section (Top)**
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: PostWidget(post: widget.post),
                ), // Display the post at the top
                // Divider(color: Colors.grey.shade300, thickness: 1),

                /// **Comments Section (Below the Post)**
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Text(
                    "Comments",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),

                /// **Display Comments**
                widget.post.comments.isEmpty
                    ? Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child:
                              Text("No comments yet. Be the first to comment!"),
                        ),
                      )
                    : ListView.builder(
                        itemCount: widget.post.comments.length,
                        shrinkWrap: true,
                        physics:
                            NeverScrollableScrollPhysics(), // Prevent inner scroll
                        itemBuilder: (context, index) {
                          final comment = widget.post.comments[index];
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundImage: NetworkImage(comment.userImage),
                            ),
                            title: Text(comment.userName,
                                style: TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text(comment.text),
                          );
                        },
                      ),

                /// **Add Comment Input**
                Padding(
                  padding: EdgeInsets.all(15),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: commentController,
                          decoration: InputDecoration(
                            hintText: "Write a comment...",
                            filled: true,
                            fillColor: Colors.grey[200],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 15, vertical: 10),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      IconButton(
                        icon: Image.asset('assets/icons/se.png',
                            height: 3.h, color: MyColors.primary),
                        onPressed: () async {
                          if (commentController.text.isNotEmpty) {
                            // Add comment to the post
                            CommentModel commentModel = CommentModel();
                            commentModel.userName = currentUser.name;
                            commentModel.userImage = currentUser.profileImage;
                            commentModel.text = commentController.text;
                            widget.post.comments.add(commentModel);
                            await FirebaseFirestore.instance
                                .collection('posts')
                                .doc(widget.post.id)
                                .set(widget.post.toJSON(),
                                    SetOptions(merge: true));

                            NotificationModel notification =
                                NotificationModel();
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

                            commentController.clear();
                            setState(() {});
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
