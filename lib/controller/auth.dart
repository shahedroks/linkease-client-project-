import 'dart:developer';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/auth/profile_detail.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';
import 'package:traveler/services/authServices.dart';
import 'package:traveler/services/firestoreServices.dart';

class AuthController extends GetxController {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController userName = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  TextEditingController fname = TextEditingController();
  TextEditingController lname = TextEditingController();
  TextEditingController uname = TextEditingController();
  TextEditingController age = TextEditingController();
  TextEditingController location = TextEditingController();
  TextEditingController price = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController bio = TextEditingController();
  TextEditingController code = TextEditingController();
  TextEditingController about = TextEditingController();
  File? profileImage;
  String profileImag = '';
  DateTime dateOfBirth = DateTime.now();
  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        locale: const Locale("de", "DE"),
        builder: (BuildContext context, Widget? child) {
          return Theme(
            data: ThemeData.light().copyWith(
              primaryColor: const Color(0xFF02B5C1), // Primary color
              colorScheme: const ColorScheme.light(
                primary: Color(0xFF02B5C1), // Header background color
                onPrimary: Colors.white, // Header text color
                surface: Colors.white, // Background color
                onSurface: Colors.black, // Date text color
              ),
              dialogBackgroundColor:
                  Colors.white, // Background color of the dialog
            ),
            child: child!,
          );
        },
        initialDate: dateOfBirth,
        firstDate: DateTime(2015, 8),
        lastDate: DateTime(2101));
    if (picked != null && picked != dateOfBirth) {
      dateOfBirth = picked;
      dob.text = DateFormat.yMd().format(dateOfBirth);
      update();
    }
  }

  PageController controller = PageController(initialPage: 0);
  PageController controller1 = PageController(initialPage: 0);
  TextEditingController dob = TextEditingController();
  TextEditingController country = TextEditingController();
  bool termCondition = false;
  int currentPage = 0;
  int currentIndex = 0;
  String countryName = '';
  String flag = '';
  File? proImage;
  FilePickerResult? result;
  File? file;
  bool user = false;
  bool partner = false;
  bool focus = false;

  Future<bool> checkEmailVarification() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print('No user is currently signed in.');
        return false;
      }
      await user.reload();
      return user.emailVerified;
    } catch (e) {
      print(e.toString());
      return false;
    }
  }

  Future<bool> sendEmailVarification() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      print(currentUser.name);
      print(currentUser.id);
      if (user == null) {
        print('No user is currently signed in.');
        return false;
      } else {
        await user.sendEmailVerification();
      }
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  updateUser() async {
    await Get.find<FirestoreServices>().updateUser(currentUser);
  }

  Future<File?> getFile(String title, int sourceType) async {
    final picker = ImagePicker();
    final XFile? picked = await picker.pickImage(
      source: sourceType == 2 ? ImageSource.gallery : ImageSource.camera,
    );

    if (picked != null) {
      final cropped = await ImageCropper().cropImage(
        sourcePath: picked.path,
        aspectRatio: const CropAspectRatio(ratioX: 4, ratioY: 4),
        compressFormat: ImageCompressFormat.jpg,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: title,
            toolbarColor: MyColors.primary,
            toolbarWidgetColor: Colors.white,
            lockAspectRatio: true,
          ),
          IOSUiSettings(
            title: title,
            aspectRatioLockEnabled: true,
          ),
        ],
      );

      if (cropped != null) return File(cropped.path);
    }

    return null;
  }

  loginUser() async {
    if (email.text.isEmpty) {
      EasyLoading.showInfo('Enter Email Address'.tr);
      return;
    }
    if (!email.text.isEmail) {
      EasyLoading.showInfo('Enter Valid Email'.tr);
      return;
    }
    if (password.text.isEmpty) {
      EasyLoading.showInfo('Enter Password'.tr);
      return;
    }
    EasyLoading.show();
    String str =
        await Get.find<AuthServices>().emailSignIn(email.text, password.text);
    if (str == "") {
      currentUser =
          await Get.put(FirestoreServices()).getUser(currentUser.id) ??
              UserModel();
      email.text = "";
      password.text = "";
      update();
      Get.offAll(const HomeDrawer());
      EasyLoading.dismiss();
    } else {
      EasyLoading.showInfo("Wrong Credentials");
    }
  }

  forgetPassword(String text) async {
    if (text == '') {
      EasyLoading.showInfo('Enter Email Address'.tr);
      return;
    }
    // if (text.isEmail) {
    //   EasyLoading.showInfo('Enter Valid Email'.tr);
    //   return;
    // }
    EasyLoading.show();
    String str = await Get.find<AuthServices>().forgetPassword(text);
    if (str == "") {
      EasyLoading.dismiss();
      EasyLoading.showInfo('Go Check Your Email'.tr);
      Get.back();
    } else {
      EasyLoading.showError(str);
    }
  }

  registerUserOO0() async {
    currentUser.email = email.text;
    currentUser.initialPassword = password.text;
    EasyLoading.show();
    String str = await Get.find<AuthServices>().emailSignUp();
    EasyLoading.dismiss();
    if (str == "") {
      await Get.find<FirestoreServices>().registerUser();
      currentUser =
          await Get.find<FirestoreServices>().getUser(currentUser.id) ??
              UserModel();
      email.text = "";
      password.text = "";
      Get.offAll(const ProfileDetail());
      return true;
    } else {
      EasyLoading.showInfo(str);
    }
  }

  gmailLogin(context) async {
    EasyLoading.show();
    bool value = await Get.find<AuthServices>().googleLogin(context);
    if (value) {
      EasyLoading.dismiss();
      email.text = currentUser.email;
      // userName.text = currentUser.name;
      update();
      UserModel? user =
          await Get.find<FirestoreServices>().getUser(currentUser.id);
      if (user == null) {
        email.text = currentUser.email;
        // userName.text = currentUser.name;
        fname.text = currentUser.name;
        await Get.find<FirestoreServices>().registerUser();
        Get.offAll(const ProfileDetail());
      } else {
        email.text = currentUser.email;
        currentUser = user;
        update();
        Get.offAll(const HomeDrawer());
      }
    } else {}
  }
}
