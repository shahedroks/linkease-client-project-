import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/models/message.dart';
import 'package:traveler/widgets/customImage.dart';

import '../../../../config/colors.dart';
import '../../../../widgets/txt_widget.dart';
import 'package:timeago/timeago.dart' as timeago;

class Bubble extends StatelessWidget {
  Bubble(this.msg, this.name, {Key? key}) : super(key: key);
  String name;
  MessageModel msg;

  @override
  Widget build(BuildContext context) => Container(
      margin: EdgeInsets.symmetric(horizontal: 2.2.w, vertical: 1.w),
      child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.end,
          textDirection: TextDirection.rtl,
          children: [_bubble(context)]));

  Widget _bubble(BuildContext context) => Container(
        constraints: BoxConstraints(maxWidth: 100.w * .6, minWidth: 10.w),
        padding: EdgeInsets.symmetric(vertical: 2.w),
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min, // Prevents Row from expanding
                  children: [
                    // Spacing between image and message
                    Flexible(
                      child: Container(
                        constraints: BoxConstraints(
                          maxWidth: 50.w, // Ensures it doesn’t exceed max width
                          minWidth: 10.w, // Keeps minimum width for small texts
                        ),
                        padding: EdgeInsets.symmetric(
                            vertical: 2.5.w, horizontal: 2.w),
                        decoration: BoxDecoration(
                          color: MyColors.primary.withOpacity(1),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                            bottomLeft: Radius.circular(15),
                          ),
                        ),
                        child: msg.type == 3
                            ? InkWell(
                                onTap: () {
                                  Get.to(FullScreen(msg.message));
                                },
                                child: FancyShimmerImage(
                                  imageUrl: msg.message,
                                  boxFit: BoxFit.cover,
                                ),
                              )
                            : Text(
                                msg.message,
                                textDirection: TextDirection.ltr,
                                style: GoogleFonts.poppins(
                                    fontSize: 14.sp, color: Colors.white),
                              ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: FancyShimmerImage(
                        imageUrl: msg.ownerImage,
                        height: 3.h, // Profile image size
                        width: 3.h,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12.0, top: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        name,
                        style: GoogleFonts.poppins(
                            fontSize: 12.8.sp, color: MyColors.grey),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12.0, top: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        timeago.format(msg.creationDate, locale: 'en_short'),
                        style: GoogleFonts.poppins(
                            fontSize: 12.8.sp, color: MyColors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      );
}

class Bubble2 extends StatelessWidget {
  Bubble2(this.msg, this.name, {Key? key}) : super(key: key);

  MessageModel msg;
  String name;
  @override
  Widget build(BuildContext context) => Container(
      margin: EdgeInsets.symmetric(horizontal: 2.2.w, vertical: 1.w),
      child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.end,
          textDirection: TextDirection.ltr,
          children: [_bubble(context)]));

  Widget _bubble(BuildContext context) => Container(
      constraints: BoxConstraints(maxWidth: 100.w * .6, minWidth: 10.w),
      padding: EdgeInsets.symmetric(vertical: 2.w),
      child: Column(
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min, // Prevents Row from expanding
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: FancyShimmerImage(
                      imageUrl: msg.ownerImage,
                      height: 3.h, // Profile image size
                      width: 3.h,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Spacing between image and message
                  Flexible(
                    child: Container(
                        constraints:
                            BoxConstraints(maxWidth: 50.w, minHeight: 10.w),
                        padding: EdgeInsets.symmetric(
                            vertical: 2.5.w, horizontal: 2.w),
                        decoration: const BoxDecoration(
                            color: Color(0xffF3F4F6),
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                                bottomRight: Radius.circular(15))),
                        child: msg.type == 3
                            ? InkWell(
                                onTap: () => Get.to(FullScreen(msg.message)),
                                child: FancyShimmerImage(
                                  imageUrl: msg.message,
                                  boxFit: BoxFit.cover,
                                ),
                              )
                            : Text(msg.message,
                                textDirection: TextDirection.ltr,
                                style: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    color: Colors.black.withOpacity(0.7)))),
                  ),
                ],
              ),
              Padding(
                  padding: const EdgeInsets.only(right: 12.0, top: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(name,
                          style: GoogleFonts.poppins(
                              fontSize: 12.8.sp, color: MyColors.grey)),
                    ],
                  )),
              Padding(
                  padding: const EdgeInsets.only(right: 12.0, top: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(timeago.format(msg.creationDate, locale: 'en_short'),
                          style: GoogleFonts.poppins(
                              fontSize: 12.8.sp, color: MyColors.grey)),
                    ],
                  ))
            ])
          ]),
        ],
      ));
}

Widget selectPopup() => PopupMenuButton<int>(
      color: const Color(0xffF9F8F8),
      constraints: BoxConstraints.expand(width: 37.w, height: 6.6.h),
      // surfaceTintColor: Colors.red,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 1,
          child: text_widget("Leave",
              fontWeight: FontWeight.w300, fontSize: 16.sp),
        ),
      ],
      // initialValue: 0,
      onCanceled: () {},
      onSelected: (value) {
        Get.back();
        // value==1?setState(() {
        //   isEdit=true;
        // }):  Get.to(PopupView(index: 3,),transition: Transition.fadeIn);
        // print(value);
      },
      icon: CircleAvatar(
        backgroundColor: Colors.white.withOpacity(0.17),
        child: const Icon(
          Icons.more_vert_outlined,
          color: Colors.white,
        ),
      ),
      offset: const Offset(0, 50),
    );
