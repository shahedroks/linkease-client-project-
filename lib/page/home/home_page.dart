import 'dart:async';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart' as intl;
import 'package:paginate_firestore/paginate_firestore.dart';
import 'package:remixicon/remixicon.dart';
import 'dart:ui' as ui;
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/home/home_utils.dart';
import 'package:traveler/page/home/screens/bottom_nav.dart';
import 'package:traveler/page/home/screens/filter_page.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';
import 'package:traveler/page/home/screens/profile_page.dart';
import 'package:traveler/page/home/screens/view_card.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/pop.dart';
import 'package:traveler/widgets/txt_field.dart';
import 'package:traveler/widgets/txt_widget.dart';
import 'package:geolocator/geolocator.dart';
import 'package:collection/collection.dart'; // Add this at the top

Set<Marker> markers = {};
bool isFirst = false;

class HomePage extends StatefulWidget {
  const HomePage({
    Key? key,
  }) : super(key: key);

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  int userIndex = 1;
  LatLng startLocation = const LatLng(27.6602292, 85.308027);
  LatLng endLocation = const LatLng(27.6599592, 85.3102498);
  bool isSearch = false;

  double _currentValue = 0.0;
  PageController controller = PageController();
  int selectPage = 0;
  LatLng? _currentPosition;
  UserModel? selectedUser;

  GoogleMapController? _controller;
  void onMarkerTap(String userId) async {
    selectedUser =
        await Get.put(FirestoreServices()).getUser(userId) ?? UserModel();
    if (!mounted) return;

    setState(() {
      show = true;
    });

    Get.find<NavControllerT>().isVisible = false;
    Get.find<NavControllerT>().update();
  }

  void bindMarkerTaps() {
    print("Binding marker taps...");

    final updatedMarkers = markers.map((marker) {
      final userId = marker.markerId.value.split('_').first;

      return marker.copyWith(
        onTapParam: () {
          print("Marker tapped: $userId");
          onMarkerTap(userId);
        },
      );
    }).toSet();

    setState(() {
      markers = updatedMarkers;
    });
  }

  @override
  void initState() {
    super.initState();
    isDefaultFilters(filters);
    bindMarkerTaps();
    if (!isFirst) {
      markers = {};
      setState(() {});
      _getCurrentLocation();
    }
  }

  /// Fetch the current location
  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        throw 'Please enable location services.';
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw 'Location permissions are denied.';
        }
      }

      if (permission == LocationPermission.deniedForever) {
        await Geolocator.openAppSettings();
        throw 'Location permissions are permanently denied. Please enable them from settings.';
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      setState(() {
        _currentPosition = LatLng(position.latitude, position.longitude);
      });

      await fetchUsersAddMarkers();
      bindMarkerTaps();
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error fetching location: $e")));
      print("Error fetching current location: $e");
    }
  }

  Future<Marker> createMarker(
      UserModel user, String country, LatLng position) async {
    BitmapDescriptor icon = await getMarkerIcon(
      user.profileImage.isEmpty
          ? "https://firebasestorage.googleapis.com/v0/b/beauty-984c8.appspot.com/o/profile%2F2024-09-27%2015%3A35%3A31.875272?alt=media&token=52ffd4be-8513-422b-a32d-e9bc1c456686"
          : user.profileImage,
      const Size(170.0, 170.0),
      message: user.timelineStatus == ""
          ? "Hello Let's connect 👋"
          : user.timelineStatus,
    );

    return Marker(
        markerId:
            MarkerId('${user.id}_${DateTime.now().millisecondsSinceEpoch}'),
        position: position,
        icon: icon,
        onTap: () {});
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        bindMarkerTaps();
      }
    });
  }

  Future<void> fetchUsersAddMarkers() async {
    EasyLoading.show();
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('users').get();
      markers.clear();
      Map<String, int> locationCount = {};
      bool cameraMoved = false;

      // Collect marker creation futures
      List<Future<Marker>> markerFutures = [];

      for (var doc in snapshot.docs) {
        final user = UserModel.toSmallModel(doc.data());

        if (user.location != null && user.location != const LatLng(0.0, 0.0)) {
          LatLng position =
              LatLng(user.location!.latitude, user.location!.longitude);
          String key = "${position.latitude},${position.longitude}";
          locationCount[key] = (locationCount[key] ?? 0) + 1;

          // Adjust position to avoid marker overlap
          position = LatLng(
            position.latitude + 0.0001 + pixelToLat(user.ver),
            position.longitude +
                0.0001 +
                pixelToLon(user.hoz, position.latitude),
          );

          // Schedule marker creation
          markerFutures.add(createMarker(user, "current", position));

          // Move camera to first valid position
          if (!cameraMoved) {
            cameraMoved = true;
            Future.delayed(const Duration(milliseconds: 300), () {
              _controller?.animateCamera(CameraUpdate.newCameraPosition(
                CameraPosition(target: position, zoom: 3.0),
              ));
            });
          }
        }
      }

      // Wait for all markers to be created in parallel
      final generatedMarkers = await Future.wait(markerFutures);

      if (!mounted) return;
      setState(() {
        markers.addAll(generatedMarkers);
        loadingPercent = 100;
        isFirst = true;
      });
      EasyLoading.dismiss();
      print("done");
    } catch (e) {
      EasyLoading.dismiss();
      print("Error fetching users: $e");
    }
  }

  TextEditingController search = TextEditingController();
  Future<void> _applyFilters() async {
    await _fetchFilteredUsersAndAddMarkers(filters);
    EasyLoading.dismiss();
  }

  bool show = false;

  final List<String> labels = ["Today", "1 W", "2 W", "1 M"];

  Widget buildTimelineSlider() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // The slider track
            SliderTheme(
              data: SliderThemeData(
                activeTrackColor: Colors.teal,
                inactiveTrackColor: Colors.teal[200],
                thumbColor: Colors.orange,
                overlayShape: SliderComponentShape.noOverlay,
                thumbShape:
                    const RoundSliderThumbShape(enabledThumbRadius: 8.0),
                trackHeight: 4.0,
              ),
              child: Slider(
                min: 0,
                max: 3,
                divisions: 3,
                value: _currentValue,
                onChanged: (value) {
                  setState(() {
                    _currentValue = value;
                    DateTime now = DateTime.now();
                    DateTime? startDate;
                    DateTime? endDate;
                    if (value == 0) {
                      startDate = now;
                      endDate = now; // "Today"
                      fetchUsersAddMarkers();
                    } else if (value == 1) {
                      startDate = now;
                      endDate = now.add(const Duration(days: 7)); // 1 Week
                      _fetchUsersAndAddMarkers(
                        startDate: endDate,
                        // endDate: endDate,
                      );
                    } else if (value == 2) {
                      startDate = now;
                      endDate = now.add(const Duration(days: 14)); // 2 Weeks
                      _fetchUsersAndAddMarkers(
                        startDate: endDate,
                        // endDate: endDate,
                      );
                    } else if (value == 3) {
                      startDate = now;
                      endDate = now.add(const Duration(days: 30)); // 1 Month
                      _fetchUsersAndAddMarkers(
                        startDate: endDate,
                        // endDate: endDate,
                      );
                    }
                  });
                },
              ),
            ),
            // Dots overlay on the slider track
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(4, (index) {
                return Container(
                  width: 10.0,
                  height: 10.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index <= _currentValue
                        ? Colors.orange
                        : Colors.grey[600],
                  ),
                );
              }),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Labels below the dots
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: ['Today', '1 Week', '2 Weeks', '1 Month']
              .asMap()
              .entries
              .map((entry) {
            int idx = entry.key;
            String label = entry.value;
            return Text(
              label,
              style: TextStyle(
                color: idx == _currentValue ? Colors.orange : Colors.black87,
                fontWeight:
                    idx == _currentValue ? FontWeight.bold : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  bool isLoadingMarkers = false;
  Future<void> _fetchFilteredUsersAndAddMarkers(
      Map<String, dynamic>? filters) async {
    setState(() {
      isLoadingMarkers = true;
      markers.clear();
      isFirst = false;
    });

    try {
      Set<Marker> newMarkers = {};
      Map<String, int> locationCount = {};
      LatLng? firstPosition;
      bool cameraMoved = false;

      for (var user in users) {
        if (filters != null) {
          // Apply filters
          if (filters.containsKey('gender') &&
              filters['gender'] != null &&
              user.gender != filters['gender']) continue;

          if (filters.containsKey('country') &&
              filters['country'] != null &&
              user.countryName != filters['country']) continue;

          if (filters.containsKey('interest') &&
              filters['interest'] != null &&
              !user.interests.contains(filters['interest'])) continue;

          if (filters.containsKey('accommodation') &&
              filters['accommodation'] != null &&
              !user.preferedAccomodations.contains(filters['accommodation'])) {
            continue;
          }

          if (filters.containsKey('lookingFor') &&
              filters['lookingFor'] != null &&
              !user.connectionTypes.contains(filters['lookingFor'])) continue;

          if (filters.containsKey('regions') &&
              filters['regions'] != null &&
              !user.preferedRegions.contains(filters['regions'])) continue;

          if (filters.containsKey('language') &&
              filters['language'] != null &&
              !user.languages.contains(filters['language'])) continue;

          if (filters.containsKey('kids') &&
              filters['kids'] != null &&
              user.children != filters['kids']) continue;

          if (filters.containsKey('userAge') &&
              filters['userAge'] is List<dynamic> &&
              filters['userAge'].length == 2) {
            int minAge = (filters['userAge'][0] as num).toInt();
            int maxAge = (filters['userAge'][1] as num).toInt();

            if (!(minAge == 18 && maxAge == 100)) {
              int userAge = int.tryParse(user.age) ?? -1;
              if (userAge != -1 && (userAge < minAge || userAge > maxAge)) {
                continue;
              }
            }
          }

          if (filters.containsKey('kidsAge') &&
              filters['kidsAge'] is List<dynamic> &&
              filters['kidsAge'].length == 2) {
            int minKidsAge = (filters['kidsAge'][0] as num).toInt();
            int maxKidsAge = (filters['kidsAge'][1] as num).toInt();

            if (!(minKidsAge == 0 && maxKidsAge == 18)) {
              if (user.childrens.isEmpty ||
                  !user.childrens.any((age) =>
                      (int.tryParse(age) ?? -1) >= minKidsAge &&
                      (int.tryParse(age) ?? -1) <= maxKidsAge)) {
                continue;
              }
            }
          }

          if (filters.containsKey('showFriends') &&
              filters['showFriends'] == true &&
              !user.friends.contains(currentUser.id)) {
            continue;
          }
        }

        // **Get the custom date filters**
        DateTime? startFilter = filters?['customStartDate'];
        DateTime? endFilter = filters?['customEndDate'];
        bool isFilteringByDate = startFilter != null || endFilter != null;

        if (isFilteringByDate) {
          // **Filter user's routes if custom dates are provided**
          List<RouteModel> filteredRoutes = user.routes.where((route) {
            bool overlaps =
                (startFilter == null || route.endDate.isAfter(startFilter)) &&
                    (endFilter == null || route.startDate.isBefore(endFilter));
            return overlaps;
          }).toList();

          if (filteredRoutes.isEmpty) continue;

          for (var route in filteredRoutes) {
            LatLng position = LatLng(route.lat, route.lng);
            String positionKey = "${position.latitude},${position.longitude}";

            if (locationCount.containsKey(positionKey)) {
              int count = locationCount[positionKey]!;
              double offset = count * 0.0001;
              position = LatLng(
                  position.latitude + offset, position.longitude + offset);
              locationCount[positionKey] = count + 1;
            } else {
              locationCount[positionKey] = 1;
            }

            if (!cameraMoved && _controller != null) {
              firstPosition = position;
              cameraMoved = true;
              _controller!.animateCamera(
                CameraUpdate.newCameraPosition(
                  CameraPosition(target: firstPosition, zoom: 3.0),
                ),
              );
            }

            Marker marker = await createMarker(user, route.name, position);
            newMarkers.add(marker);
          }
        } else {
          // **No custom date filter: Show user location instead**
          if (user.location != null) {
            LatLng userPosition =
                LatLng(user.location!.latitude, user.location!.longitude);

            if (!cameraMoved && _controller != null) {
              firstPosition = userPosition;
              cameraMoved = true;
              _controller!.animateCamera(
                CameraUpdate.newCameraPosition(
                  CameraPosition(target: firstPosition, zoom: 3.0),
                ),
              );
            }

            Marker userMarker =
                await createMarker(user, "User Location", userPosition);
            newMarkers.add(userMarker);
          }
        }
      }

      setState(() {
        markers = newMarkers;
      });
    } catch (e) {
      print("Error fetching users: $e");
    } finally {
      setState(() {
        isLoadingMarkers = false;
      });
    }
  }

  Future<void> _fetchUsersAndAddMarkers({
    DateTime? startDate,
    // DateTime? endDate,
  }) async {
    setState(() {
      markers.clear();
      isFirst = false;
    });
    try {
      Query query = FirebaseFirestore.instance.collection('users');

      QuerySnapshot snapshot = await query.get();

      // ✅ Clear previous markers before adding new ones
      setState(() {
        markers.clear();
      });

      Set<Marker> newMarkers = {};
      Map<String, int> locationCount = {}; // Track duplicate locations
      LatLng? firstPosition;
      bool cameraMoved = false;

      for (var doc in snapshot.docs) {
        UserModel user =
            UserModel.toSmallModel(doc.data() as Map<String, dynamic>);

        if (user.routes.isNotEmpty && user.publicRoutes) {
          for (var route in user.routes) {
            LatLng position = LatLng(route.lat, route.lng);
            String positionKey = "${position.latitude},${position.longitude}";

            if (locationCount.containsKey(positionKey)) {
              int count = locationCount[positionKey]!;
              position = LatLng(
                position.latitude + (count * 0.0001),
                position.longitude + (count * 0.0001),
              );
              locationCount[positionKey] = count + 1;
            } else {
              locationCount[positionKey] = 1;
            }

            // Move camera to first valid position
            if (!cameraMoved) {
              firstPosition = position;
              cameraMoved = true;
              _controller?.animateCamera(
                CameraUpdate.newCameraPosition(
                  CameraPosition(target: firstPosition, zoom: 3.0),
                ),
              );
            }
            if (startDate != null &&
                !startDate.isBefore(route.startDate) &&
                !startDate.isAfter(route.endDate)) {
              Marker marker = await createMarker(user, route.name, position);
              if (route.name.toLowerCase() == 'kabul') {
                print('Kabul');
              }
              setState(() {
                newMarkers.add(marker);
                markers = newMarkers;
              });
            }

            // Create and add markers dynamically
          }
        }
      }
    } catch (e) {
      print("Error fetching users: $e");
    }
  }

  double metersPerDegreeLat = 111320; // Approx. meters per latitude degree
  double metersPerDegreeLon = 111320; // Approximate, adjust for latitude
  double loadingPercent = 0.0;
  double pixelToLat(double pixels) {
    return pixels / metersPerDegreeLat;
  }

  double pixelToLon(double pixels, double latitude) {
    double metersPerDegree = metersPerDegreeLon * cos(latitude * (pi / 180));
    return pixels / metersPerDegree;
  }

  bool isDefaultFilters(Map<String, dynamic>? filters) {
    final defaultFilters = {
      'gender': null,
      'country': null,
      'interest': null,
      'accommodation': null,
      'lookingFor': null,
      'regions': null,
      'customStartDate': null,
      'customEndDate': null,
      'showFriends': false,
      'language': null,
      'kids': null,
      'visitedCountry': null,
      'userAge': [18.0, 100.0],
      'kidsAge': [0.0, 18.0]
    };

    return const DeepCollectionEquality().equals(filters, defaultFilters);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: const Color(0xfff2f2f2),
        body: Stack(
          children: [
            if (currentUser.location ==
                null) // Gradient overlay but without blocking the scrollable image section
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 40.h, // Set the desired height for the gradient
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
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
            Positioned.fill(
              child: Stack(
                children: [
                  SizedBox(
                    height: 100.h,
                    width: 100.w,
                    child: GoogleMap(
                        key: const ValueKey("google_map"),
                        mapType: MapType.normal,
                        myLocationEnabled: false,
                        myLocationButtonEnabled: false,
                        initialCameraPosition: CameraPosition(
                            target: LatLng(
                                currentUser.position != null
                                    ? currentUser.position!.latitude
                                    : 33.489044,
                                currentUser.position != null
                                    ? currentUser.position!.longitude
                                    : 73.089211),
                            zoom: 2.0),
                        zoomControlsEnabled: true,
                        markers: markers,
                        onMapCreated: (GoogleMapController controller) {
                          _controller = controller;
                          if (_controller != null) {
                            _controller!.setMapStyle(mapStyle);
                          }
                        }),
                  ),
                  if (loadingPercent < 100 && loadingPercent != 0.0) ...[
                    Positioned(
                        top: 14.h,
                        right: 20.w,
                        left: 20.w,
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.black.withOpacity(.5),
                              borderRadius: BorderRadius.circular(10)),
                          // height: 20.h,
                          width: 40.w,
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20.0),
                            child: Center(
                              child: Column(children: <Widget>[
                                SizedBox(height: 1.5.h),
                                text_widget(
                                    "Loading Map: ${loadingPercent.toStringAsFixed(0)}%",
                                    fontSize: 15.sp,
                                    color: Colors.white),
                                SizedBox(height: 1.h),
                                LinearProgressIndicator(
                                  value: loadingPercent / 100,
                                  color: MyColors.primary,
                                ),
                                SizedBox(height: 2.h)
                              ]),
                            ),
                          ),
                        ))
                  ],
                  if (isLoadingMarkers)
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Image.asset(
                            "assets/images/logo.gif",
                            height: 16.h,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                      bottom: 10.h,
                      right: 20.0,
                      child: Column(
                        children: <Widget>[
                          InkWell(
                            onTap: () {
                              _controller?.animateCamera(CameraUpdate.zoomIn());
                            },
                            child: Card(
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.white),
                                height: 4.h,
                                width: 4.h,
                                child: const Icon(
                                  Icons.add,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              _controller
                                  ?.animateCamera(CameraUpdate.zoomOut());
                            },
                            child: Card(
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.white),
                                height: 4.h,
                                width: 4.h,
                                child: const Icon(
                                  Icons.remove,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              _controller
                                  ?.animateCamera(CameraUpdate.zoomOut());
                              markers = {};
                              filters = {
                                'gender': null,
                                'country': null,
                                'interest': null,
                                'accommodation': null,
                                'lookingFor': null,
                                'regions': null,
                                'customStartDate': null,
                                'customEndDate': null,
                                'showFriends': false,
                                'language': null,
                                'kids': null,
                                'visitedCountry': null,
                                'userAge': [18.0, 100.0],
                                'kidsAge': [0.0, 18.0]
                              };
                              isFirst = false;
                              setState(() {});
                              _getCurrentLocation();
                            },
                            child: Card(
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Colors.white),
                                height: 4.h,
                                width: 4.h,
                                child: const Icon(
                                  Icons.replay,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )),
                ],
              ),
            ),
            Column(
              children: [
                SizedBox(
                  height: 14.h,
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22.0),
                      child: Row(
                        children: [
                          onPress(
                              ontap: () {
                                FocusManager.instance.primaryFocus!.unfocus();
                                Get.find<MyDrawerController>().toggleDrawer();
                              },
                              child: CircleAvatar(
                                  radius: 2.h,
                                  backgroundColor: Colors.white,
                                  child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Image.asset(
                                          "assets/icons/draw.png")))),
                          const Spacer(),
                          InkWell(
                            onTap: () {},
                            child: Container(
                              height: 4.h,
                              decoration: BoxDecoration(
                                  color: MyColors.white,
                                  borderRadius: BorderRadius.circular(40)),
                              child: Row(
                                children: [
                                  SizedBox(width: 2.w),
                                  CircleAvatar(
                                    radius: 1.5.h,
                                    backgroundColor: MyColors.primary1,
                                    child: Icon(
                                      Icons.people,
                                      color: Colors.white,
                                      size: 1.7.h,
                                    ),
                                  ),
                                  SizedBox(width: 2.w),
                                  text_widget('People'.tr,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp),
                                  SizedBox(width: 2.w),
                                ],
                              ),
                            ),
                          ),
                          const Spacer(),
                          InkWell(
                            splashColor: Colors.transparent,
                            onTap: () {
                              isSearch = !isSearch;
                              search.text = '';
                              setState(() {});
                            },
                            child: CircleAvatar(
                              radius: 2.h,
                              backgroundColor: Colors.white,
                              child: Image.asset(
                                "assets/icons/ss2.png",
                                color: isSearch
                                    ? MyColors.primary
                                    : Colors.grey.shade500,
                                height: 2.h,
                              ),
                            ),
                          ),
                          const Spacer(),
                          InkWell(
                            onTap: () {
                              showDialog(
                                  useSafeArea: false,
                                  context: context,
                                  barrierDismissible: true,
                                  barrierColor: Colors.grey.withOpacity(0.6),
                                  builder: (context) => const ComingSoon());
                            },
                            child: Container(
                              height: 4.h,
                              decoration: BoxDecoration(
                                  color: MyColors.white,
                                  borderRadius: BorderRadius.circular(40)),
                              child: Row(
                                children: [
                                  SizedBox(width: 2.w),
                                  CircleAvatar(
                                    radius: 1.5.h,
                                    backgroundColor: MyColors.primary1,
                                    child: Icon(
                                      Icons.place,
                                      color: Colors.white,
                                      size: 1.7.h,
                                    ),
                                  ),
                                  SizedBox(width: 2.w),
                                  text_widget('Places'.tr,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp),
                                  SizedBox(width: 2.w),
                                ],
                              ),
                            ),
                          ),
                          const Spacer(),
                          InkWell(
                            onTap: () async {
                              filters = await Get.to(() => FilterPage(filters));
                              if (filters == null) {
                                // await _getCurrentLocation();
                                // setState(() {});
                                return;
                              }
                              if (!isDefaultFilters(filters)) {
                                await _applyFilters();
                              } else {
                                _currentValue = 0.0;
                                await _getCurrentLocation();
                                setState(() {});
                              }
                            },
                            child: CircleAvatar(
                              radius: 2.2.h,
                              backgroundColor: MyColors.white,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(
                                  "assets/icons/filter.png",
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // if (isSearch) SizedBox(height: 2.h),
                if (isSearch)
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
                      bColor: Colors.transparent,
                    ),
                  ),
                if (search.text.isNotEmpty) searchBox()
              ],
            ),
            show
                ? Positioned.fill(
                    child: Container(
                    color: MyColors.primary.withOpacity(0.9),
                    child: SafeArea(
                      child: Column(
                        children: [
                          // Spacer(),
                          Row(
                            children: [
                              const Spacer(),
                              onPress(
                                  ontap: () {
                                    selectedUser = null;
                                    setState(() {
                                      show = false;
                                    });
                                    Get.find<NavControllerT>().isVisible = true;
                                    Get.find<NavControllerT>().update();
                                  },
                                  child: CircleAvatar(
                                    radius: 1.5.h,
                                    backgroundColor: Colors.white,
                                    child: Icon(
                                      Remix.close_line,
                                      color: MyColors.primary,
                                      size: 3.h,
                                    ),
                                  )),
                              SizedBox(width: 5.w),
                            ],
                          ),
                          SizedBox(height: 1.h),
                          generalCard(),
                          // Spacer(),
                        ],
                      ),
                    ),
                  ))
                : const SizedBox(),
            !show
                ? Positioned.fill(
                    child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      children: [
                        const Spacer(),
                        filters == null || isDefaultFilters(filters)
                            ? SizedBox(
                                width: 80.w,
                                child: buildTimelineSlider(),
                              )
                            : const SizedBox(),
                        SizedBox(height: 3.h),
                      ],
                    ),
                  ))
                : const SizedBox(),
            if (currentUser.location ==
                null) // Gradient overlay but without blocking the scrollable image section
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 100.h, // Set the desired height for the gradient
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: LinearGradient(
                      colors: [
                        MyColors.primary.withOpacity(0.7),
                        MyColors.primary.withOpacity(0.7),
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
              ),
            if (currentUser.location ==
                null) // Gradient overlay but without blocking the scrollable image section
              Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  top: 0,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 1.5.h),
                        SafeArea(
                          child: Row(
                            children: [
                              SizedBox(
                                width: 4.w,
                              ),
                              onPress(
                                  ontap: () {
                                    Get.find<MyDrawerController>()
                                        .toggleDrawer();
                                  },
                                  child: CircleAvatar(
                                      radius: 2.h,
                                      backgroundColor: Colors.white,
                                      child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Image.asset(
                                              "assets/icons/draw.png")))),
                              const Spacer(),
                            ],
                          ),
                        ),
                        const Spacer(),
                        Container(
                          height: 40.h,
                          width: 80.w,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: const Color(0xffC8C8C8),
                              ),
                              borderRadius: BorderRadius.circular(40)),
                          child: Center(
                            child: Column(
                              children: [
                                const Spacer(),
                                Image.asset(
                                  "assets/images/logo.gif",
                                  height: 16.h,
                                ),
                                SizedBox(height: 3.h),
                                text_widget(
                                    "Set your location in Settings -> Location feature, to see users and their routes on the Map."
                                        .tr,
                                    fontSize: 16.sp,
                                    textAlign: TextAlign.center,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400),
                                const Spacer(),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),
                        SizedBox(height: 3.5.h),
                      ],
                    ),
                  )),
          ],
        ));
  }

  Container searchBox() {
    return Container(
      margin: EdgeInsets.only(top: 2.h),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(10)),
      height: 50.h,
      width: 95.w,
      child: PaginateFirestore(
          key: Key(search.text),
          onEmpty: Container(),
          // padding: EdgeInsets.only(bottom: 13.h),
          itemBuilder: (context, documentSnapshots, index) {
            UserModel user = UserModel.toModel(
                documentSnapshots[index].data() as Map<String, dynamic>);

            if (user.id == currentUser.id) {
              return Container();
            } else {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    if (user.id != currentUser.id) {
                      Get.to(ViewCard(user: user));
                    } else {
                      Get.to(const ProfilePage(
                        isBack: true,
                      ));
                    }
                  },
                  child: Container(
                    height: 16.h,
                    width: 80.w,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: MyColors.grey.withOpacity(.4)),
                    child: Row(
                      children: [
                        user.profileImage == ""
                            ? Container(
                                height: 14.h,
                                width: 22.w,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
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
                                borderRadius: BorderRadius.circular(10),
                                child: FancyShimmerImage(
                                    height: 14.h,
                                    boxFit: BoxFit.cover,
                                    width: 22.w,
                                    imageUrl: user.profileImage),
                              ),
                        SizedBox(width: 2.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            text_widget(user.name,
                                color: MyColors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.sp),
                            SizedBox(
                              width: 55.w,
                              child: Wrap(
                                alignment: WrapAlignment.start,
                                runAlignment: WrapAlignment.center,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5.0, horizontal: 3),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: MyColors.primary1,
                                          borderRadius:
                                              BorderRadius.circular(40)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0, vertical: 5),
                                        child: text_widget(
                                          "${user.age} years",
                                          fontSize: 12.sp,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 1.w),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5.0, horizontal: 3),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: const Color(0xffF8F8F8),
                                          borderRadius:
                                              BorderRadius.circular(40)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0, vertical: 5),
                                        child: text_widget(
                                          user.travelerKinds[0],
                                          fontSize: 12.sp,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 1.w),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5.0, horizontal: 3),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: const Color(0xffF8F8F8),
                                          borderRadius:
                                              BorderRadius.circular(40)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0, vertical: 5),
                                        child: text_widget(
                                          user.interests[0],
                                          fontSize: 12.sp,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 1.w),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5.0, horizontal: 3),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: MyColors.primary,
                                          borderRadius:
                                              BorderRadius.circular(40)),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0, vertical: 5),
                                        child: text_widget(
                                          user.countryName,
                                          fontSize: 12.sp,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 1.w),
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5.0, horizontal: 3),
                                      child: Container(
                                        clipBehavior: Clip.none,
                                        padding: const EdgeInsets.all(0),
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                              color: Colors.white,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(40)),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 14.0, vertical: 5),
                                          child: text_widget(
                                            user.languages[0] + " +1",
                                            fontSize: 12.sp,
                                            color: Colors.black,
                                          ),
                                        ),
                                      )),
                                ],
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              );
            }
          },
          query: FirebaseFirestore.instance.collection('users').where(
              'searchParameter',
              arrayContains: search.text.toLowerCase()),
          itemBuilderType: PaginateBuilderType.listView,
          isLive: true),
    );
  }

  generalCard() {
    return Container(
      height: 83.h,
      width: 92.w,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: MyColors.primary)),
      child: Stack(
        children: [
          PageView.builder(
            controller: controller,
            itemCount:
                selectedUser!.images.length + 1, // Handle empty images list
            onPageChanged: (value) {
              setState(() {
                selectPage = value;
              });
            },
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: FancyShimmerImage(
                  imageUrl: selectedUser!.images.length == index
                      ? selectedUser!.profileImage
                      : selectedUser!.images[index],
                  boxFit: BoxFit.cover,
                  width: Get.width,
                  height: Get.height,
                ),
              );
            },
          ),
          // Gradient overlay but without blocking the scrollable image section
          // Positioned(
          //   bottom: 0,
          //   left: 0,
          //   right: 0,
          // child: Container(
          //   height: 40.h, // Set the desired height for the gradient
          //   decoration: BoxDecoration(
          //     borderRadius: BorderRadius.circular(30),
          //     gradient: LinearGradient(
          //       colors: [
          //         MyColors.primary,
          //         MyColors.primary.withOpacity(0.8),
          //         MyColors.primary.withOpacity(0.6),
          //         Colors.white.withOpacity(0.02),
          //       ],
          //       begin: Alignment.bottomCenter,
          //       end: Alignment.topCenter,
          //     ),
          //   ),
          // ),
          // ),
          Positioned.fill(
            bottom: 0,
            right: 0,
            left: 0,
            child: SizedBox(
              height: 50.h,
              child: Stack(
                children: [
                  Column(
                    children: [
                      const Spacer(),
                      Stack(
                        children: [
                          Positioned(
                            bottom: 0,
                            child: Container(
                              width: 92.w,
                              height: 70
                                  .h, // Set the desired height for the gradient
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                gradient: LinearGradient(
                                  colors: [
                                    // MyColors.primary,
                                    Colors.white.withOpacity(0.9),
                                    Colors.white.withOpacity(0.7),
                                    Colors.white.withOpacity(0.5),
                                    Colors.white.withOpacity(0.0062),
                                    Colors.white.withOpacity(0.0002),
                                    Colors.white.withOpacity(0.0001),
                                  ],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24.0, vertical: 12),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              text_widget(
                                                selectedUser!.name,
                                                color: Colors.white,
                                                fontSize: 19.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              // SizedBox(width: 1.w),
                                              // if (selectedUser!
                                              //     .address.isNotEmpty)
                                              //   Container(
                                              //     decoration: BoxDecoration(
                                              //       color: MyColors.primary,
                                              //       borderRadius:
                                              //           BorderRadius.circular(
                                              //               40),
                                              //     ),
                                              //     child: Padding(
                                              //       padding: const EdgeInsets
                                              //           .symmetric(
                                              //           horizontal: 12.0,
                                              //           vertical: 3),
                                              //       child: text_widget(
                                              //         '12 Km',
                                              //         fontSize: 13.sp,
                                              //         color: Colors.white,
                                              //       ),
                                              //     ),
                                              //   ),
                                            ],
                                          ),
                                          SizedBox(height: 1.5.h),
                                          Wrap(
                                            alignment: WrapAlignment.start,
                                            children: [
                                              if (selectedUser!
                                                  .countryName.isNotEmpty)
                                                _buildTag(
                                                    selectedUser!.countryName,
                                                    backgroundColor:
                                                        MyColors.primary1),
                                              // for (var language
                                              //     in selectedUser!.languages)
                                              _buildTag(
                                                  selectedUser!.languages[0],
                                                  backgroundColor:
                                                      Colors.white),
                                              // for (var interest in selectedUser!.interests)
                                              _buildTag(
                                                  selectedUser!.interests[0],
                                                  borderColor: Colors.white,
                                                  textColor: Colors.black),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    SmoothPageIndicator(
                                      controller: controller,
                                      count: selectedUser!.images.length + 1,
                                      axisDirection: Axis.horizontal,
                                      effect: WormEffect(
                                        dotColor: Colors.white.withOpacity(0.3),
                                        activeDotColor: MyColors.white,
                                        dotHeight: 1.h,
                                        dotWidth: 1.h,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 1.5.h),
                                _buildSection(
                                  title: "Children:",
                                  items: selectedUser!.childrens
                                      .map((child) => "Age: $child")
                                      .toList(),
                                ),
                                _buildSection(
                                  title: "Next Destination:",
                                  items: selectedUser!.routes.map((route) {
                                    final date = route
                                        .startDate; // Use RouteModel's date property
                                    final destination = route
                                        .name; // Use RouteModel's name property

                                    return "${intl.DateFormat('dd, MMM').format(date)} - $destination";
                                  }).toList(),
                                ),
                                _buildSection(
                                  title: "Interest:",
                                  items: selectedUser!.interests
                                      .map((child) => "$child")
                                      .toList(),
                                ),
                                SizedBox(height: 1.5.h),
                                onPress(
                                    ontap: () {
                                      if (selectedUser!.id != currentUser.id) {
                                        Get.to(ViewCard(user: selectedUser!));
                                      } else {
                                        Get.to(const ProfilePage(
                                          isBack: true,
                                        ));
                                      }
                                    },
                                    child: Container(
                                      height: 3.h,
                                      width: 25.w,
                                      decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(.8),
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Center(
                                        child: text_widget('View Profile',
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold,
                                            color: MyColors.primary),
                                      ),
                                    )),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String text,
      {Color backgroundColor = Colors.white,
      Color textColor = Colors.black,
      Color borderColor = Colors.transparent}) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(40),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4),
          child: text_widget(
            text,
            fontSize: 13.sp,
            color: textColor,
          ),
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required List<String> items}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 20.w,
              child: text_widget(title,
                  color: Colors.black,
                  fontSize: 13.7.sp,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 1.5.w),
            Expanded(
              // width: 50.w,
              child: Wrap(
                  spacing: 8.0, // space between items
                  runSpacing: 2.0, // space between lines
                  children: [
                    for (var item in items)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 5.0, horizontal: 3),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.80),
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12.0, vertical: 5),
                            child: text_widget(
                              item,
                              fontSize: 13.5.sp,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      )
                  ]),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        Image.asset("assets/images/div.png"),
        SizedBox(height: 1.h),
      ],
    );
  }
}
