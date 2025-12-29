import 'dart:io';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/controller/auth.dart';
import 'package:traveler/page/auth/add_photo.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/language_pop.dart';
import 'package:traveler/widgets/txt_widget.dart';

import '../../widgets/txt_field.dart';

class ProfileDetail extends StatefulWidget {
  const ProfileDetail({Key? key}) : super(key: key);

  @override
  State<ProfileDetail> createState() => _ProfileDetailState();
}

class _ProfileDetailState extends State<ProfileDetail> {
  final List<String> gender = ["Male", "Female", "Other"];
  String? selectedValue1;
  final List<String> _countries = [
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

  int age = 0;
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(
        init: AuthController(),
        builder: (AuthController _) => Scaffold(
              backgroundColor: Colors.white,
              body: SingleChildScrollView(
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 22.0, vertical: 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Spacer(),
                            LanguageDropdown(),
                          ],
                        ),
                        SizedBox(height: 2.h),
                        Center(
                          child: Image.asset(
                            "assets/icons/Dark.png",
                            height: 4.4.h,
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Image.asset(
                          "assets/icons/profile.png",
                          height: 4.h,
                        ),
                        SizedBox(height: 4.h),
                        Center(
                          child: InkWell(
                            onTap: () async {
                              _.profileImage =
                                  await _.getFile('Select Profile Image'.tr, 2);
                              setState(() {});
                            },
                            child: _.profileImage != null
                                ? Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        child: Image.file(
                                          _.profileImage!,
                                          height: 13.2.h,
                                          width: 13.2.h,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Positioned.fill(
                                          child: Align(
                                        alignment: Alignment.bottomRight,
                                        child: CircleAvatar(
                                          radius: 1.8.h,
                                          backgroundColor: Colors.white,
                                          child: Icon(Remix.camera_2_fill,
                                              size: 2.h,
                                              color: MyColors.primary1),
                                        ),
                                      ))
                                    ],
                                  )
                                : currentUser.profileImage != ""
                                    ? Stack(
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            child: FancyShimmerImage(
                                              imageUrl:
                                                  currentUser.profileImage,
                                              height: 13.2.h,
                                              width: 13.2.h,
                                              boxFit: BoxFit.cover,
                                            ),
                                          ),
                                          Positioned.fill(
                                              child: Align(
                                            alignment: Alignment.bottomRight,
                                            child: CircleAvatar(
                                              radius: 1.8.h,
                                              backgroundColor: Colors.white,
                                              child: Icon(Remix.camera_2_fill,
                                                  size: 2.h,
                                                  color: MyColors.primary1),
                                            ),
                                          ))
                                        ],
                                      )
                                    : Stack(
                                        children: [
                                          CircleAvatar(
                                            radius: 6.6.h,
                                            backgroundColor: MyColors.primary,
                                            child: Icon(
                                              Remix.user_3_fill,
                                              color: Colors.white,
                                              size: 4.h,
                                            ),
                                          ),
                                          Positioned.fill(
                                              child: Align(
                                            alignment: Alignment.bottomRight,
                                            child: CircleAvatar(
                                              radius: 1.8.h,
                                              backgroundColor: Colors.white,
                                              child: Icon(Remix.camera_2_fill,
                                                  size: 2.h,
                                                  color: MyColors.primary1),
                                            ),
                                          ))
                                        ],
                                      ),
                          ),
                        ),
                        SizedBox(height: 3.h),
                        text_widget("First name".tr,
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                        SizedBox(height: 1.5.h),
                        textFieldWithPrefixSuffuxIconAndHintText(
                          "First name".tr,
                          controller: _.fname,
                          fillColor: Colors.white,
                          mainTxtColor: Colors.black,
                          obsecure: false,
                          radius: 40,
                          hintColor: const Color(0xff1E1E1E),
                          bColor: const Color(0xffDFDFDF),
                        ),
                        SizedBox(height: 3.h),
                        text_widget("Last Name (Optional)".tr,
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                        SizedBox(height: 1.5.h),
                        textFieldWithPrefixSuffuxIconAndHintText(
                          "Last Name".tr,
                          controller: _.lname,
                          fillColor: Colors.white,
                          mainTxtColor: Colors.black,
                          obsecure: false,
                          radius: 40,
                          hintColor: const Color(0xff1E1E1E),
                          bColor: const Color(0xffDFDFDF),
                        ),
                        SizedBox(height: 3.h),
                        text_widget("User Name".tr,
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                        SizedBox(height: 1.5.h),
                        textFieldWithPrefixSuffuxIconAndHintText(
                          "User Name".tr,
                          controller: _.uname,
                          fillColor: Colors.white,
                          mainTxtColor: Colors.black,
                          obsecure: false,
                          radius: 40,
                          hintColor: const Color(0xff1E1E1E),
                          bColor: const Color(0xffDFDFDF),
                        ),
                        SizedBox(height: 3.h),
                        text_widget("Bio".tr,
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                        SizedBox(height: 1.5.h),
                        bioField(
                          "Write bio",
                          controller: _.bio,
                          fillColor: Colors.white,
                          mainTxtColor: Colors.black,
                          obsecure: false,
                          radius: 22,
                          line: 5,
                          pad2: 200,
                          hintColor: const Color(0xff1E1E1E),
                          bColor: const Color(0xffDFDFDF),
                        ),
                        SizedBox(height: 3.h),
                        text_widget("Select Gender".tr,
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                        SizedBox(height: 1.5.h),
                        customDropDown(gender, "Select Gender", selectedValue1,
                            (val) {
                          setState(() {
                            selectedValue1 = val;
                            currentUser.gender = val ?? '';
                          });
                        }),
                        SizedBox(height: 3.h),
                        text_widget("Date of Birth".tr,
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                        SizedBox(height: 1.5.h),
                        InkWell(
                          onTap: () async {
                            currentUser.dob = await showDatePicker(
                              context: context,
                              locale: const Locale(
                                  "de", "DE"), // Set locale to German
                              builder: (BuildContext context, Widget? child) {
                                return Theme(
                                  data: ThemeData.light().copyWith(
                                    primaryColor: const Color(
                                        0xFF02B5C1), // Primary color
                                    colorScheme: const ColorScheme.light(
                                      primary: Color(
                                          0xFF02B5C1), // Header background color
                                      onPrimary:
                                          Colors.white, // Header text color
                                      surface: Colors.white, // Background color
                                      onSurface:
                                          Colors.black, // Date text color
                                    ),
                                    dialogBackgroundColor: Colors
                                        .white, // Background color of the dialog
                                  ),
                                  child: child!,
                                );
                              },
                              initialDate: DateTime(2000, 8),
                              firstDate: DateTime(1950, 8),
                              lastDate: DateTime(2101),
                            );
                            if (currentUser.dob != null) {
                              age = calculateAge(
                                  currentUser.dob ?? DateTime.now());
                              _.dob.text = DateFormat('dd MMM, yyyy')
                                  .format(currentUser.dob!);
                              setState(() {});
                            }
                          },
                          child: textFieldWithPrefixSuffuxIconAndHintText(
                            "Enter Date of Birth".tr,
                            controller: _.dob,
                            fillColor: Colors.white,
                            mainTxtColor: Colors.black,
                            obsecure: false,
                            enable: false,
                            radius: 40,
                            hintColor: const Color(0xff1E1E1E),
                            isSuffix: true,
                            suffixIcon: "assets/images/dob.png",
                            bColor: const Color(0xffDFDFDF),
                          ),
                        ),
                        if (age != 0)
                          Row(
                            children: [
                              text_widget('$age years old',
                                  fontSize: 13.sp, fontWeight: FontWeight.bold),
                            ],
                          ),
                        SizedBox(height: 3.h),
                        text_widget("Country of Origin".tr,
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                        SizedBox(height: 1.5.h),
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              border: Border.all(color: Colors.grey.shade400)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 4, horizontal: 20),
                            child: DropdownButtonHideUnderline(
                                child: DropdownButton2(
                                    isExpanded: true,
                                    hint: Text(
                                      'Select Country',
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey[600]),
                                    ),
                                    items: _countries
                                        .map((country) =>
                                            DropdownMenuItem<String>(
                                              value: country,
                                              child: Text(
                                                country,
                                                style: GoogleFonts.poppins(
                                                    color: Colors.black54,
                                                    fontSize: 15.sp),
                                              ),
                                            ))
                                        .toList(),
                                    value: _.country.text == ""
                                        ? null
                                        : _.country.text,
                                    onChanged: (value) {
                                      setState(() {
                                        _.country.text = value as String;
                                      });
                                    })),
                          ),
                        ),
                        SizedBox(height: 6.h),
                        gradientButton("Next".tr,
                            font: 16,
                            txtColor: MyColors.white, ontap: () async {
                          if ((_.profileImage != null ||
                                  currentUser.profileImage != '') &&
                              _.fname.text.isNotEmpty &&
                              age != 0 &&
                              _.uname.text.isNotEmpty &&
                              _.bio.text.isNotEmpty &&
                              currentUser.dob != null &&
                              _.country.text.isNotEmpty &&
                              currentUser.gender != '') {
                            if ((await Get.find<FirestoreServices>()
                                .checkUserNameExist(_.uname.text))) {
                              EasyLoading.showInfo(
                                  'Username already exist. Please try something different.');
                              return;
                            }
                            currentUser.username = _.uname.text;
                            currentUser.firstName = _.fname.text;
                            currentUser.lastName = _.lname.text;
                            currentUser.name =
                                "${currentUser.firstName} ${currentUser.lastName}";
                            currentUser.countryName = _.country.text;
                            currentUser.age = age.toString();
                            currentUser.bio = _.bio.text;
                            if (_.profileImage != null) {
                              String img =
                                  await uploadPic('profile', _.profileImage!);

                              currentUser.profileImage = img;
                            }
                            await Get.find<FirestoreServices>()
                                .updateUser(currentUser);
                            Get.offAll(const AddPhoto());
                          } else {
                            EasyLoading.showInfo('Missing Information');
                          }
                        },
                            isGrediant: false,
                            width: 90,
                            radius: BorderRadius.circular(40),
                            height: 6,
                            isColor: true,
                            clr: MyColors.primary),
                        SizedBox(height: 50.h),
                      ],
                    ),
                  ),
                ),
              ),
            ));
  }
}

Future<String> uploadPic(String folder, File image) async {
  String link = "";
  FirebaseStorage storage = FirebaseStorage.instance;

  try {
    if (image.path == "") return link;
    EasyLoading.show();
    Reference ref = storage.ref().child("$folder/${DateTime.now().toString()}");
    UploadTask uploadTask = ref.putData(
      await image.readAsBytes(),
      SettableMetadata(contentType: 'image/jpeg'),
    );
    var res = await uploadTask;
    link = await res.ref.getDownloadURL();
    EasyLoading.dismiss();
  } catch (_) {
    EasyLoading.showError(_.toString());
  }
  return link;
}

Widget customDropDown(List<String> items, String title, String? selectedValue,
    ValueChanged<String?> onChanged) {
  return Container(
    height: title == 'Choose Language' ||
            title == 'Group For' ||
            title == 'Select Country'
        ? 5.h
        : 6.h,
    width: 100.w,
    decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(
          color: const Color(0xffDFDFDF),
        )),
    child: Row(
      children: [
        SizedBox(width: 3.w),
        Expanded(
          child: DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              isExpanded: true,
              hint: Text(
                selectedValue ?? title,
                style: GoogleFonts.nunito(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w400,
                    color:
                        selectedValue != null ? Colors.black : Colors.black54),
              ),
              items: items
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: GoogleFonts.nunito(
                            fontSize: 14.sp,
                          ),
                        ),
                      ))
                  .toList(),
              dropdownStyleData: DropdownStyleData(
                  decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              )),
              onChanged: onChanged,
              buttonStyleData: ButtonStyleData(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                height: title == 'Choose Language' ? 4.5.h : 6.h,
                width: 100.w,
              ),
              iconStyleData: IconStyleData(
                  icon: Image.asset(
                "assets/images/drop.png",
                height: title == 'Choose Language' ||
                        title == 'Group For' ||
                        title == 'Select Country'
                    ? 1.h
                    : 1.5.h,
              )),
              menuItemStyleData: const MenuItemStyleData(
                height: 40,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
