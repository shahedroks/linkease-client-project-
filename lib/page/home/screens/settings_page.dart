import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:place_picker_google/place_picker_google.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/auth/change_password.dart';
import 'package:traveler/page/home/screens/add_route.dart';
import 'package:traveler/page/home/screens/bottom_nav.dart';
import 'package:traveler/page/home/screens/edit_profile.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';
import 'package:traveler/page/home/screens/subscription_page.dart';
import 'package:traveler/services/authServices.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_widget.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  List txt = [
    "Edit Profile",
    "Change Password",
    "Subscription",
    "Add Routes",
    "Location",
    // "Change Language",
  ];
  List imgs = [
    "assets/icons/ep1.png",
    "assets/icons/ep2.png",
    "assets/icons/ep3.png",
    "assets/icons/ep4.png",
    "assets/icons/ep5.png",
    // "assets/icons/ep6.png",
  ];
  RangeValues _rangeValues = const RangeValues(50, 1000);
  File? proImage;
  GeoPoint? points;
  Future<String> uploadPic(File image) async {
    String link = "";
    try {
      Reference ref = FirebaseStorage.instance
          .ref()
          .child("profileImages/${currentUser.id}/${DateTime.now()}");
      UploadTask uploadTask = ref.putFile(image);
      var res = await uploadTask;
      link = await res.ref.getDownloadURL();
    } catch (_) {
      print(_);
    }
    return link;
  }

  void _showOffsetConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: Colors.white,
          title: Text(
            "Offset Set",
            style: GoogleFonts.nunito(fontWeight: FontWeight.bold),
          ),
          content: Text(
            "You have set an offset of ${_rangeValues.start.toInt()} - ${_rangeValues.end.toInt()} meters from your actual location.",
            style: GoogleFonts.nunito(fontSize: 16),
          ),
          actions: <Widget>[
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child:
                  Text("Done", style: GoogleFonts.nunito(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    if (currentUser.hoz != 0.0 && currentUser.ver != 0.0) {
      _rangeValues = RangeValues(currentUser.hoz, currentUser.ver);
      setState(() {});
    }
    super.initState();
  }

  Future<void> _pickAndUploadProfileImage() async {
    final picker = ImagePicker();
    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      // Crop the image to 4:4 aspect ratio
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedFile.path,
        aspectRatio: const CropAspectRatio(ratioX: 4, ratioY: 4),
        compressFormat: ImageCompressFormat.jpg,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Image',
            toolbarColor: MyColors.primary,
            toolbarWidgetColor: Colors.white,
            lockAspectRatio: true,
          ),
          IOSUiSettings(
            title: 'Crop Image',
            aspectRatioLockEnabled: true,
          ),
        ],
      );

      if (croppedFile != null) {
        EasyLoading.show(status: 'Uploading...');
        File file = File(croppedFile.path);

        currentUser.profileImage = await uploadPic(file);
        await Get.find<FirestoreServices>().updateUser(currentUser);
        currentUser =
            (await Get.find<FirestoreServices>().getUser(currentUser.id)) ??
                UserModel();

        setState(() {});
        EasyLoading.dismiss();
        EasyLoading.showSuccess('Profile Picture Updated');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                    decoration: BoxDecoration(
                        color: MyColors.primary,
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(40),
                          bottomRight: Radius.circular(40),
                        )),
                    height: 30.h,
                    width: Get.width,
                    child: Column(
                      children: [
                        const Spacer(),
                        InkWell(
                          onTap: _pickAndUploadProfileImage,
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: currentUser.profileImage.isNotEmpty
                                    ? FancyShimmerImage(
                                        imageUrl: currentUser.profileImage,
                                        height: 13.h,
                                        width: 13.h,
                                        boxFit: BoxFit.cover,
                                      )
                                    : CircleAvatar(
                                        radius: 6.4.h,
                                        backgroundColor: Colors.white,
                                        child: Icon(
                                          Icons.person,
                                          size: 4.h,
                                          color: MyColors.primary,
                                        ),
                                      ),
                              ),
                              Positioned(
                                bottom: 5,
                                right: 5,
                                child: CircleAvatar(
                                  radius: 1.5.h,
                                  backgroundColor: Colors.white,
                                  child: Icon(
                                    Icons.edit,
                                    size: 2.h,
                                    color: MyColors.primary,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ), // Spacer(),
                        SizedBox(height: 2.h),
                      ],
                    )),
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
                      child: Row(
                        children: [
                          onPress(
                              ontap: () {
                                Get.find<MyDrawerController>().active = 0;
                                Get.find<MyDrawerController>().update();
                                Get.find<NavControllerT>().selectedIndex = 0;
                                Get.find<NavControllerT>().update();
                                Get.offAll(const HomeDrawer(),
                                    transition: Transition.noTransition);
                                setState(() {});
                              },
                              child: Image.asset(
                                "assets/icons/back.png",
                                height: 2.h,
                              )),
                          const Spacer(),
                          text_widget(
                            "Profile",
                            fontSize: 18.sp,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 5.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        SizedBox(
                          width: 77.w,
                          child: Column(
                            children: [
                              ...List.generate(txt.length, (index) {
                                return onPress(
                                  ontap: () async {
                                    if (index == 4) {
                                      LocationResult? result = await showDialog(
                                        useSafeArea: false,
                                        context: context,
                                        barrierDismissible: true,
                                        barrierColor: Colors.white,
                                        builder: (context) => SafeArea(
                                          child: Column(
                                            children: [
                                              SizedBox(height: 1.4.h),
                                              Row(
                                                children: [
                                                  SizedBox(width: 2.w),
                                                  onPress(
                                                    ontap: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: const Icon(
                                                      Icons.arrow_back,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  const Spacer(),
                                                  Center(
                                                    child: text_widget(
                                                      "Set your location",
                                                      color: MyColors.black,
                                                      fontSize: 18.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  const Spacer(),
                                                  onPress(
                                                    ontap: () {},
                                                    child: const Icon(
                                                      Remix.close_fill,
                                                      color: Colors.transparent,
                                                    ),
                                                  ),
                                                  SizedBox(width: 2.w),
                                                ],
                                              ),
                                              SizedBox(height: 2.h),
                                              SizedBox(
                                                height: 80.h,
                                                child: Stack(
                                                  children: [
                                                    // PlacePicker without the nearby list
                                                    Positioned(
                                                      top: 0,
                                                      left: 0,
                                                      right: 0,
                                                      bottom: 20.h,
                                                      child: PlacePicker(
                                                        initialLocation: currentUser
                                                                    .location !=
                                                                null
                                                            ? LatLng(
                                                                currentUser
                                                                    .location!
                                                                    .latitude,
                                                                currentUser
                                                                    .location!
                                                                    .longitude)
                                                            : null,
                                                        selectedPlaceWidgetBuilder:
                                                            (context, state,
                                                                selectedPlace) {
                                                          return Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              SizedBox(
                                                                  height: 4.h),
                                                              if (selectedPlace !=
                                                                  null)
                                                                Padding(
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          16.0,
                                                                      vertical:
                                                                          8.0),
                                                                  child:
                                                                      ElevatedButton(
                                                                    onPressed:
                                                                        () {
                                                                      // Manually close the picker and pass the selected place
                                                                      // _showOffsetConfirmationDialog(
                                                                      //     context);
                                                                      Navigator.of(
                                                                              context)
                                                                          .pop(
                                                                              selectedPlace);
                                                                    },
                                                                    style: ElevatedButton
                                                                        .styleFrom(
                                                                      backgroundColor:
                                                                          Colors
                                                                              .white, // White background
                                                                      foregroundColor:
                                                                          MyColors
                                                                              .primary1, // Primary color for text
                                                                      padding: const EdgeInsets
                                                                          .symmetric(
                                                                          vertical:
                                                                              8.0,
                                                                          horizontal:
                                                                              30.0),
                                                                      shape:
                                                                          RoundedRectangleBorder(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8.0),
                                                                      ),
                                                                    ),
                                                                    child: Text(
                                                                      "Confirm Location",
                                                                      style:
                                                                          TextStyle(
                                                                        fontSize:
                                                                            15.sp,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        color: MyColors
                                                                            .primary, // Text in MyColors.primary1
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                            ],
                                                          );
                                                        },
                                                        onPlacePicked:
                                                            (result) {
                                                          // Handle the selected location

                                                          Navigator.of(context)
                                                              .pop(result);
                                                        },
                                                        enableNearbyPlaces:
                                                            false,
                                                        apiKey: kGoogleApiKey,
                                                      ),
                                                    ),
                                                    // Accuracy Slider
                                                    Positioned(
                                                      bottom: 10,
                                                      left: 0,
                                                      right: 0,
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 16,
                                                                vertical: 10),
                                                        child: Column(
                                                          children: [
                                                            Row(
                                                              children: [
                                                                text_widget(
                                                                  "Set location accuracy",
                                                                  fontSize:
                                                                      14.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                              ],
                                                            ),
                                                            SizedBox(
                                                                height: 2.h),
                                                            StatefulBuilder(
                                                              builder: (BuildContext
                                                                      context,
                                                                  StateSetter
                                                                      setState) {
                                                                return Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    SliderTheme(
                                                                      data: SliderTheme.of(
                                                                              context)
                                                                          .copyWith(
                                                                        trackHeight:
                                                                            3.0,
                                                                        trackShape:
                                                                            const RoundedRectSliderTrackShape(),
                                                                        activeTrackColor:
                                                                            MyColors.primary1, // Keep active track color same
                                                                        inactiveTrackColor:
                                                                            const Color(0xffE8E9F1), // Keep inactive track color same
                                                                        thumbColor:
                                                                            MyColors.primary, // Keep thumb (head) color same
                                                                        thumbShape:
                                                                            const RoundSliderThumbShape(enabledThumbRadius: 6.0), // Slightly larger for visibility
                                                                        overlayColor: MyColors
                                                                            .primary1
                                                                            .withOpacity(0.2),
                                                                        overlayShape:
                                                                            const RoundSliderOverlayShape(overlayRadius: 8.0),
                                                                        activeTickMarkColor:
                                                                            Colors.transparent,
                                                                        inactiveTickMarkColor:
                                                                            Colors.transparent,
                                                                        valueIndicatorColor:
                                                                            MyColors.primary1, // Keep value indicator same
                                                                        valueIndicatorTextStyle: const TextStyle(
                                                                            color:
                                                                                Colors.white,
                                                                            fontSize: 13.0),
                                                                        showValueIndicator:
                                                                            ShowValueIndicator.never, // Always show values
                                                                      ),
                                                                      child:
                                                                          RangeSlider(
                                                                        min: 50,
                                                                        max:
                                                                            2000,
                                                                        values:
                                                                            _rangeValues,
                                                                        divisions:
                                                                            150,
                                                                        labels:
                                                                            RangeLabels(
                                                                          _rangeValues
                                                                              .start
                                                                              .round()
                                                                              .toString(),
                                                                          _rangeValues
                                                                              .end
                                                                              .round()
                                                                              .toString(),
                                                                        ),
                                                                        onChanged:
                                                                            (RangeValues
                                                                                values) {
                                                                          setState(
                                                                              () {
                                                                            _rangeValues =
                                                                                values;
                                                                          });
                                                                        },
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            4.0), // Minimal space
                                                                    Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        Text(
                                                                          "${_rangeValues.start.round()} meters",
                                                                          style:
                                                                              TextStyle(
                                                                            fontSize:
                                                                                14.sp,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            color:
                                                                                MyColors.primary, // Same color as track and thumb
                                                                          ),
                                                                        ),
                                                                        Text(
                                                                          "${_rangeValues.end.round()} meters",
                                                                          style:
                                                                              TextStyle(
                                                                            fontSize:
                                                                                14.sp,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                            color:
                                                                                MyColors.primary, // Same color as track and thumb
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                );
                                                              },
                                                            ),
                                                            SizedBox(
                                                                height: 3.h),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );

                                      if (result != null) {
                                        EasyLoading.show();
                                        String loc =
                                            result.formattedAddress as String;
                                        points = GeoPoint(
                                            result.latLng!.latitude,
                                            result.latLng!.longitude);

                                        if (points != null) {
                                          GeoPoint geoPoint = GeoPoint(
                                              result.latLng!.latitude,
                                              result.latLng!.longitude);
                                          currentUser.location = geoPoint;
                                          currentUser.address = loc;
                                          currentUser.hoz = _rangeValues.start;
                                          currentUser.ver = _rangeValues.end;
                                          await Get.find<FirestoreServices>()
                                              .updateUser(currentUser);
                                          currentUser = await Get.find<
                                                      FirestoreServices>()
                                                  .getUser(currentUser.id) ??
                                              UserModel();
                                          print(currentUser.location);
                                          setState(() {});
                                        }

                                        EasyLoading.dismiss();
                                        _showOffsetConfirmationDialog();
                                        setState(() {});
                                      }
                                    }

                                    index == 0
                                        ? Get.to(const EditProfile())
                                        : index == 1
                                            ? Get.to(const ChangePassword())
                                            : index == 2
                                                ? Get.to(
                                                    const SubscriptionPage())
                                                : index == 3
                                                    ? Get.to(const AddRoute())
                                                    : const SizedBox();
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(
                                              imgs[index],
                                              height: 2.2.h,
                                            ),
                                            SizedBox(width: 5.w),
                                            text_widget(
                                              txt[index],
                                              fontSize: 14.7.sp,
                                              color: const Color(0xff747070),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 1.6.h),
                                        const Divider(
                                          color: Color(0xffCFCFCF),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                              // SizedBox(height: 2.h),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: () async {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              backgroundColor: Colors.white,
                                              title:
                                                  const Text("Delete Account"),
                                              content: const Text(
                                                  "Are you sure you want to delete your account?"),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.of(context)
                                                          .pop(),
                                                  child: const Text(
                                                    "Cancel",
                                                    style: TextStyle(
                                                        color: Colors.black),
                                                  ),
                                                ),
                                                TextButton(
                                                    onPressed: () async {
                                                      await Get.find<
                                                              AuthServices>()
                                                          .deleteAccount(
                                                              currentUser.id);

                                                      Navigator.of(context)
                                                          .pop();
                                                    },
                                                    child: const Text("Delete",
                                                        style: TextStyle(
                                                            color:
                                                                Colors.red))),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.delete_outlined,
                                            size: 2.2.h,
                                            color: Colors.red,
                                          ),
                                          SizedBox(width: 5.w),
                                          text_widget(
                                            'Delete Account',
                                            fontSize: 14.7.sp,
                                            color: Colors.red,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 1.6.h),
                                    const Divider(
                                      color: Color(0xffCFCFCF),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 13.h),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

String kGoogleApiKey = GetPlatform.isAndroid
    ? "AIzaSyCYDi_pDXcK5MwffAeTqIWZi1RiOK_47d4"
    : "AIzaSyCtEDCykUDeCa7QkT-LK63xQ7msSXNZoq0";
