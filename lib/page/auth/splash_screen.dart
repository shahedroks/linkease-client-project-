import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/auth/choose_interest.dart';
import 'package:traveler/page/auth/profile_detail.dart';
import 'package:traveler/page/auth/welcome_page.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    fetchUsersFromFirebase();
    Timer(const Duration(seconds: 2), () async {
      currentUser.id != ""
          ? currentUser.profileImage == "" || currentUser.dob == null
              ? Get.offAll(const ProfileDetail())
              : currentUser.interests.isEmpty
                  ? Get.offAll(const ChooseInterest())
                  : Get.offAll(const HomeDrawer())
          : Get.offAll(const WelcomePage());
    });
  }

  Future<List<UserModel>> fetchUsersFromFirebase() async {
    try {
      QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection('users').get();

      for (var doc in snapshot.docs) {
        users.add(UserModel.toModel(doc.data() as Map<String, dynamic>));
      }
    } catch (e) {
      print("Error fetching users: $e");
    }
    return users;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset("assets/images/splash.png",
              fit: BoxFit.cover, height: Get.height, width: Get.width),
        ),
      ],
    );
  }
}
