import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/controller/auth.dart';
import 'package:traveler/page/auth/welcome_2.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/language_pop.dart';
import 'package:traveler/widgets/txt_widget.dart';
import 'dart:io';

import 'package:file_picker/file_picker.dart';

class AddPhoto extends StatefulWidget {
  const AddPhoto({Key? key}) : super(key: key);

  @override
  State<AddPhoto> createState() => _AddPhotoState();
}

class _AddPhotoState extends State<AddPhoto> {
  final List<File> _selectedImages = []; // List to store selected images
  Future<void> uploadImages() async {
    FirebaseStorage storage = FirebaseStorage.instance;

    try {
      EasyLoading.show(status: "Uploading images...");
      for (File image in _selectedImages) {
        if (image.path == "") continue; // Skip empty paths

        // Generate a unique filename using timestamp
        String fileName = DateTime.now().toString();

        // Reference to Firebase Storage
        Reference ref = storage.ref().child("userImage/$fileName");

        // Upload the image
        UploadTask uploadTask = ref.putData(
          await image.readAsBytes(),
          SettableMetadata(contentType: 'image/jpeg'),
        );

        // Wait for the upload to complete and get the download URL
        var res = await uploadTask;
        String link = await res.ref.getDownloadURL();

        // Add the download URL to the list
        currentUser.images.add(link);
      }
      EasyLoading.dismiss();
      EasyLoading.showSuccess("Images uploaded successfully!");
    } catch (e) {
      EasyLoading.dismiss();
      EasyLoading.showError("Failed to upload images: $e");
    }
  }

  Future<void> _pickImages() async {
    // Use FilePicker to select multiple images
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: true,
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _selectedImages.addAll(result.files.map((file) => File(file.path!)));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          gradientButton("Next".tr, font: 16, txtColor: MyColors.white,
              ontap: () async {
            if (_selectedImages.isEmpty) {
              EasyLoading.showInfo('Select at lease 1 images');
              return;
            }
            await uploadImages();
            await Get.find<FirestoreServices>().updateUser(currentUser);
            Get.to(const WelcomePage2());
          },
              isGrediant: false,
              width: 90,
              radius: BorderRadius.circular(40),
              height: 6,
              isColor: true,
              clr: MyColors.primary),
          SizedBox(height: 1.h),
          Center(
            child: InkWell(
              onTap: () {
                Get.to(const WelcomePage2());
              },
              child: text_widget(
                "Skip".tr,
                color: Colors.black,
                decoration: TextDecoration.underline,
                decorationColor: Colors.black,
                fontSize: 15.5.sp,
              ),
            ),
          ),
        ],
      ),
      body: GetBuilder<AuthController>(
        init: AuthController(),
        builder: (AuthController _) => SingleChildScrollView(
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 22.0, vertical: 0),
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
                    child: Image.asset("assets/icons/Dark.png", height: 4.4.h),
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        "assets/icons/adpp.png",
                        height: 4.h,
                      ),
                      SizedBox(width: 2.w),
                      text_widget('(Optional)')
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Center(
                    child: InkWell(
                      onTap: () {
                        _pickImages();
                      },
                      child: Image.asset("assets/icons/adp.png"),
                    ),
                  ),
                  SizedBox(height: 3.h),
                  SizedBox(height: 3.h),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ..._selectedImages.map((image) {
                        return Stack(
                          children: [
                            Container(
                              height: 12.h,
                              width: 12.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: FileImage(image),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                                top: 0,
                                right: 0,
                                child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _selectedImages.remove(image);
                                      });
                                    },
                                    child: Container(
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(Icons.close,
                                            size: 2.h, color: Colors.white))))
                          ],
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget customDropDown(List<String> items, String title, String? selectedValue,
    ValueChanged<String?> onChanged) {
  return Container(
    height: 6.h,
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
              onChanged: onChanged,
              dropdownStyleData: DropdownStyleData(
                  decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              )),
              buttonStyleData: ButtonStyleData(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                height: 6.h,
                width: 100.w,
              ),
              iconStyleData: IconStyleData(
                  icon: Image.asset(
                "assets/images/drop.png",
                height: 1.5.h,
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
