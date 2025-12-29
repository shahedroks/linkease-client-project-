import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paginate_firestore/paginate_firestore.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/home/chat/chat_page.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_field.dart';
import 'package:traveler/widgets/txt_widget.dart';

class StartChat extends StatefulWidget {
  const StartChat({Key? key}) : super(key: key);

  @override
  State<StartChat> createState() => _StartChatState();
}

class _StartChatState extends State<StartChat> {
  TextEditingController search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus!.unfocus();
      },
      child: Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
            width: 90.w,
            // height: 45.h,

            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), color: Colors.white),
            // color: Color(0xfff9f8f6),

            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 1.4.h),
                  Row(
                    children: [
                      const Spacer(),
                      onPress(
                          ontap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Remix.close_fill,
                            color: Colors.black,
                          ))
                    ],
                  ),
                  SizedBox(height: 1.4.h),
                  Center(
                    child: text_widget("Start Chat".tr,
                        color: MyColors.black,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 2.h),
                  SizedBox(
                    width: 90.w,
                    child: textFieldWithPrefixSuffuxIconAndHintText(
                      "Search here...".tr,
                      controller: search,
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
                  ),
                  SizedBox(height: 2.h),
                  Container(
                    margin: EdgeInsets.only(top: 2.h),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10)),
                    height: 50.h,
                    width: 95.w,
                    child: PaginateFirestore(
                        key: Key(search.text),
                        onEmpty: Container(),
                        // padding: EdgeInsets.only(bottom: 13.h),
                        itemBuilder: (context, documentSnapshots, index) {
                          UserModel user = UserModel.toModel(
                              documentSnapshots[index].data()
                                  as Map<String, dynamic>);
                          if (user.id == currentUser.id) {
                            return const SizedBox();
                          } else {
                            return userWidgetChat(user);
                          }
                        },
                        query: search.text.isEmpty
                            ? FirebaseFirestore.instance.collection('users')
                            : FirebaseFirestore.instance
                                .collection('users')
                                .where('searchParameter',
                                    arrayContains: search.text.toLowerCase()),
                        itemBuilderType: PaginateBuilderType.listView,
                        isLive: true),
                  )
                ],
              ),
            )),
      ),
    );
  }

  Padding userWidgetChat(UserModel user) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        // height: 16.h,
        // width: 80.w,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: MyColors.grey.withOpacity(.4))),
        child: Row(
          children: [
            user.profileImage == ""
                ? Container(
                    height: 4.h,
                    width: 4.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Colors.white),
                    child: Center(
                      child: Icon(
                        Icons.person,
                        size: 5.h,
                        color: MyColors.primary,
                      ),
                    ),
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: FancyShimmerImage(
                        height: 4.h,
                        boxFit: BoxFit.cover,
                        width: 4.h,
                        imageUrl: user.profileImage),
                  ),
            SizedBox(width: 2.w),
            SizedBox(
              width: 55.w,
              child: Row(
                children: [
                  text_widget(user.name,
                      color: MyColors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp),
                  const Spacer(),
                  InkWell(
                    onTap: () async {
                      Get.to(UserChatPage(user));
                    },
                    child: Image.asset("assets/icons/n3.png",
                        height: 2.h, color: MyColors.primary),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
