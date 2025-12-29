import 'dart:async';
import 'dart:developer';
import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/notification.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/home/screens/card_widget.dart';
import 'package:traveler/page/home/screens/profile_page.dart';
import 'package:traveler/page/home/screens/view_card.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/ontap.dart';

class TravellerCard extends StatefulWidget {
  const TravellerCard({Key? key}) : super(key: key);

  @override
  State<TravellerCard> createState() => _ExampleCard1State();
}

class _ExampleCard1State extends State<TravellerCard> {
  final AppinioSwiperController _controller = AppinioSwiperController();
  bool _showHeart = false;
  StreamSubscription? _userSubscription;
  StreamSubscription? _usersSubscription;
  List<UserModel> cardUsers = [];
  bool isCame = true;
  void startListeningToCurrentUser() {
    _userSubscription = FirebaseFirestore.instance
        .collection('users')
        .doc(currentUser.id)
        .snapshots()
        .listen((snapshot) {
      if (snapshot.exists) {
        UserModel updatedUser = UserModel.toModel(snapshot.data()!);
        if (currentUser != updatedUser) {
          setState(() {
            currentUser = updatedUser;
          });
        }
      }
    });
  }

  void stopListeningToCurrentUser() {
    _userSubscription?.cancel();
  }

  void startListeningToUsers() {
    _usersSubscription = FirebaseFirestore.instance
        .collection('users')
        .snapshots()
        .listen((snapshot) {
      List<UserModel> updatedUsers =
          snapshot.docs.map((doc) => UserModel.toModel(doc.data())).toList();

      if (users != updatedUsers) {
        setState(() {
          users = updatedUsers;
          for (var id in currentUser.blockedUsers) {
            users.removeWhere((e) => e.id == id);
            setState(() {});
          }
          setMe(); // Refresh cardUsers
        });
      }
    });
  }

  void stopListeningToUsers() {
    _usersSubscription?.cancel();
  }

  void setMe() {
    cardUsers = users
        .where((user) =>
            !currentUser.following.contains(user.id) &&
            currentUser.id != user.id)
        .toList();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    for (var id in currentUser.blockedUsers) {
      users.removeWhere((e) => e.id == id);
      setState(() {});
    }
    startListeningToCurrentUser();
    startListeningToUsers();
    _triggerShakeAnimation();
  }

  @override
  void dispose() {
    stopListeningToCurrentUser();
    stopListeningToUsers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return cardUsers.isEmpty
        ? SizedBox(
            height: 90.h,
            child: const Center(child: Text('Ops.. nothing to show')),
          )
        : Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.68,
                child: AppinioSwiper(
                  backgroundCardCount:
                      2, // Prevents extra card from disappearing
                  swipeOptions: const SwipeOptions.all(),
                  controller: _controller,
                  onSwipeEnd: (int index, int direction,
                      SwiperActivity activity) async {
                    if (activity.direction == AxisDirection.right) {
                      // Show animation FIRST
                      _triggerHeartAnimation();
                      Future.delayed(const Duration(seconds: 2), () {
                        if (isFirst) {
                          isFirst =
                              false; // Allow normal swiping after first one
                          return; // Do nothing on first swipe
                        }

                        currentUser.following.add(cardUsers[index].id);
                        Get.find<FirestoreServices>().updateUser(currentUser);
                        UserModel x = cardUsers[index];
                        if (cardUsers[index]
                            .following
                            .contains(currentUser.id)) {
                          NotificationModel notification = NotificationModel();
                          notification.id = FirebaseFirestore.instance
                              .collection('notifications')
                              .doc()
                              .id;
                          notification.receiverId = cardUsers[index].id;
                          notification.userId = currentUser.id;
                          notification.userImg = currentUser.profileImage;
                          notification.title = "Congratulations, It's a match!";
                          notification.userName = currentUser.name;
                          notification.additionalId = currentUser.id;
                          notification.type = 7;
                          notification.body =
                              "You got a match with ${currentUser.name}";

                          Get.find<FirestoreServices>()
                              .setNotification(notification);

                          showDialog(
                            context: context,
                            barrierDismissible: true,
                            barrierColor: Colors.grey.withOpacity(0.6),
                            builder: (context) => _matchDialog(x),
                          );
                        }

                        _controller.setCardIndex(index);
                      });
                    }
                  },
                  onEnd: _onEnd,
                  cardCount: cardUsers.length,
                  cardBuilder: (BuildContext context, int index) {
                    return ExampleCard(candidate: cardUsers[index]);
                  },
                ),
              ),
              if (_showHeart) _buildHeartAnimation(),
            ],
          );
  }

  /// Trigger the red heart animation.
  void _triggerHeartAnimation() {
    setState(() {
      _showHeart = true;
    });

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _showHeart = false;
        isCame = false;
      });
    });
  }

  /// Build the heart animation overlay.
  Widget _buildHeartAnimation() {
    return Positioned.fill(
      child: Center(
        child: AnimatedOpacity(
          opacity: _showHeart ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 500),
          child: AnimatedSlide(
            duration: const Duration(milliseconds: 500),
            offset: _showHeart ? const Offset(0, -1) : const Offset(0, 0),
            child: isCame
                ? const SizedBox()
                : const Icon(
                    Icons.favorite,
                    size: 100,
                    color: Colors.red,
                  ),
          ),
        ),
      ),
    );
  }

  Widget _matchDialog(UserModel user) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
          width: 95.w,
          height: 90.h,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20), color: Colors.white),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: FancyShimmerImage(
                  imageUrl: user.profileImage,
                  width: 95.w,
                  height: 90.h,
                  boxFit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 30.h,
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(
                      colors: [
                        MyColors.primary,
                        MyColors.primary.withOpacity(0.8),
                        MyColors.primary.withOpacity(0.6),
                        Colors.white.withOpacity(0.02),
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
              ),
              Positioned(
                  bottom: 10.h,
                  left: 20,
                  right: 20,
                  child: Center(
                    child: Image.asset(
                      'assets/images/match1.png',
                      width: 80.w,
                    ),
                  )),
              Positioned(
                  bottom: 2.h,
                  left: 20,
                  right: 20,
                  child: Center(
                    child: onPress(
                        ontap: () {
                          if (user.id != currentUser.id) {
                            Get.to(ViewCard(user: user));
                          } else {
                            Get.to(const ProfilePage(
                              isBack: true,
                            ));
                          }
                        },
                        child: Image.asset(
                          "assets/icons/vp1.png",
                          height: 3.h,
                        )),
                  )),
              Positioned(
                  top: 10,
                  right: 10,
                  child: InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: CircleAvatar(
                      backgroundColor: MyColors.primary,
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                      ),
                    ),
                  )),
            ],
          )),
    );
  }

  bool isFirst = true;

  /// Trigger a shake animation.
  void _triggerShakeAnimation() {
    Future.delayed(const Duration(seconds: 1), _shakeCard);
    setState(() {});
  }

  /// Called when all cards are swiped.
  void _onEnd() {
    log('End of cards reached!');
  }

  /// Shake the card back and forth.
  Future<void> _shakeCard() async {
    const double distance = 30;

    await _controller.animateTo(
      const Offset(-distance, 0), // Move left
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );

    await _controller.animateTo(
      const Offset(distance, 0), // Move right
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );

    await _controller.animateTo(
      const Offset(0, 0), // Return to center
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
  }
}
