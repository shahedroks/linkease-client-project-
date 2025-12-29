import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/page/home/screens/card.dart';
import 'package:traveler/page/home/screens/filter_page.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/pop.dart';

class MatchesPages extends StatefulWidget {
  const MatchesPages({Key? key}) : super(key: key);

  @override
  State<MatchesPages> createState() => _MatchesPagesState();
}

class _MatchesPagesState extends State<MatchesPages> {
  @override
  @override
  void initState() {
    super.initState();
    if (currentUser.isNew) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
            useSafeArea: false,
            context: context,
            barrierDismissible: true,
            barrierColor: MyColors.primary.withOpacity(0.6),
            builder: (context) => const TutorialPop());
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 8),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    onPress(
                        ontap: () {
                          Get.find<MyDrawerController>().toggleDrawer();
                        },
                        child: Image.asset(
                          "assets/icons/draw.png",
                          height: 2.h,
                        )),
                    const Spacer(),
                  ],
                ),
                SizedBox(height: 4.h),
                const TravellerCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
