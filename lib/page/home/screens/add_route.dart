import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/services/city.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_field.dart';
import 'package:traveler/widgets/txt_widget.dart';

import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:geocoding/geocoding.dart'; // For location-to-coordinates conversion

class AddRoute extends StatefulWidget {
  const AddRoute({Key? key}) : super(key: key);

  @override
  State<AddRoute> createState() => _AddRouteState();
}

class _AddRouteState extends State<AddRoute> {
  DateTime dateOfBirth = DateTime.now();
  DateTime? selectedStartDate;
  DateTime? selectedDateEnd;
  String? _selectedCountry;
  LatLng? points;
  bool unsure = false;
  fetchCoordinates() async {
    LatLng? coords = await getLatLngFromLocation(countryController.text);

    if (coords != null) {
      print("Latitude: ${coords.latitude}, Longitude: ${coords.longitude}");
      points = LatLng(coords.latitude, coords.longitude);
      setState(() {});
      // return;
    } else {
      EasyLoading.showInfo('Try another place, or try like: city, country ');
      print("Location not found!");
      return;
    }
  }

//DateFormat('dd MMM yyyy').format(_selectedDate!)
  Future<void> _addRoute() async {
    _selectedCountry = countryController.text;
    if (selectedStartDate != null &&
        selectedDateEnd != null &&
        _selectedCountry != null &&
        countryController.text.isNotEmpty) {
      RouteModel route = RouteModel();
      await fetchCoordinates();
      print('ooooo');
      route.name = _selectedCountry!;
      route.lat = points!.latitude;
      route.lng = points!.longitude;
      route.startDate = selectedStartDate!;
      route.endDate = selectedDateEnd!;
      currentUser.routes.add(route);
      setState(() {});
      print('ppppp');
      points = null;
      selectedDateEnd = null;
      selectedStartDate = null;
      _selectedCountry = null;
      unsure = false;
      countryController.text = '';
      print("Route added to currentUser!");

      await Get.find<FirestoreServices>().updateUser(currentUser);
      currentUser =
          (await Get.find<FirestoreServices>().getUser(currentUser.id)) ??
              UserModel();
    } else {
      EasyLoading.showInfo('Missing information');
    }
    setState(() {});
  }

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
    }
  }

  bool public = true;
  TextEditingController countryController = TextEditingController();

  @override
  void initState() {
    getLengthofRoutes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 1.h),
                Row(
                  children: [
                    onPress(
                      ontap: () {
                        Get.back();
                      },
                      child: Image.asset(
                        "assets/icons/back.png",
                        height: 2.h,
                      ),
                    ),
                    const Spacer(),
                    text_widget(
                      "Add Routes",
                      fontSize: 18.sp,
                    ),
                  ],
                ),
                SizedBox(height: 5.h),
                Row(
                  children: [
                    text_widget(
                      "Make my Routes public for \nTravel Memory",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    const Spacer(),
                    Transform.scale(
                      scale: 0.7,
                      child: Switch(
                        value: currentUser.publicRoutes,
                        inactiveTrackColor: Colors.white,
                        activeTrackColor: MyColors.primary1,
                        onChanged: (value) async {
                          EasyLoading.show();
                          setState(() {
                            currentUser.publicRoutes = value;
                          });
                          await Get.find<FirestoreServices>()
                              .updateUser(currentUser);
                          EasyLoading.dismiss();
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.5.h),
                const Divider(),
                SizedBox(height: 1.5.h),

                // Date & Location Input Section
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xffff3f3f3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(22.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        text_widget("Select Date".tr,
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                        SizedBox(height: 1.5.h),
                        onPress(
                          ontap: () async {
                            DateTime? selectedDate = await showDatePicker(
                              firstDate: DateTime(2015, 8),
                              lastDate: DateTime(2101),
                              context: context,
                              locale: const Locale("de", "DE"),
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
                            );
                            if (selectedDate != null) {
                              setState(() {
                                selectedStartDate = selectedDate;
                              });
                            }
                          },
                          child: textFieldWithPrefixSuffuxIconAndHintText(
                            selectedStartDate != null
                                ? DateFormat('dd MMMM yyyy')
                                    .format(selectedStartDate!)
                                : "Select Depart Date",
                            enable: false,
                            fillColor: Colors.transparent,
                            mainTxtColor: Colors.black,
                            radius: 40,
                            hintColor: const Color(0xff1E1E1E),
                            isSuffix: true,
                            suffixIcon: "assets/icons/rot.png",
                            bColor: const Color(0xffDFDFDF),
                          ),
                        ),
                        SizedBox(height: 3.h),
                        text_widget("Select Date".tr,
                            fontSize: 14.sp, fontWeight: FontWeight.w600),
                        SizedBox(height: 1.5.h),
                        onPress(
                          ontap: () async {
                            DateTime? selectedDate = await showDatePicker(
                              context: context,
                              firstDate: DateTime(2015, 8),
                              lastDate: DateTime(2101),
                              locale: const Locale("de", "DE"),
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
                            );
                            if (selectedDate != null) {
                              setState(() {
                                selectedDateEnd = selectedDate;
                              });
                            }
                          },
                          child: textFieldWithPrefixSuffuxIconAndHintText(
                            selectedDateEnd != null
                                ? DateFormat('dd MMMM yyyy')
                                    .format(selectedDateEnd!)
                                : "Select Return Date",
                            enable: false,
                            fillColor: Colors.transparent,
                            mainTxtColor: Colors.black,
                            radius: 40,
                            hintColor: const Color(0xff1E1E1E),
                            isSuffix: true,
                            suffixIcon: "assets/icons/rot.png",
                            bColor: const Color(0xffDFDFDF),
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Center(
                          child: text_widget("Or".tr,
                              fontSize: 13.sp, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(height: .6.h),
                        Row(
                          children: [
                            Transform.scale(
                              scale: .9,
                              child: Checkbox(
                                  value: unsure,
                                  checkColor: MyColors.primary,
                                  activeColor: Colors.white,
                                  onChanged: (v) {
                                    unsure = v ?? false;
                                    if (unsure) {
                                      selectedDateEnd = DateTime(2099, 12, 31);
                                    } else {
                                      selectedDateEnd = null;
                                    }
                                    setState(() {});
                                  }),
                            ),
                            text_widget("Return unsure?".tr,
                                fontSize: 14.sp, fontWeight: FontWeight.w500),
                          ],
                        ),
                        SizedBox(height: 3.h),
                        textFieldWithPrefixSuffuxIconAndHintText(
                          "Enter Country or City Name".tr,
                          controller: countryController,
                          fillColor: Colors.white,
                          mainTxtColor: Colors.black,
                          obsecure: false,
                          radius: 40,
                          hintColor: const Color(0xff1E1E1E),
                          isPrefix: false,
                          bColor: const Color(0xffDFDFDF),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 4.h),
                gradientButton(
                  "Add Route".tr,
                  font: 16,
                  txtColor: MyColors.white,
                  ontap: _addRoute,
                  isGrediant: false,
                  width: 90,
                  radius: BorderRadius.circular(40),
                  height: 6,
                  isColor: true,
                  clr: MyColors.primary,
                ),
                SizedBox(height: 1.5.h),
                const Divider(color: Color(0xffCECECE)),
                SizedBox(height: 3.h),
                text_widget("My Routes",
                    fontSize: 16.sp, fontWeight: FontWeight.w500),
                SizedBox(height: 3.h),

                // Routes List
                currentUser.routes.isNotEmpty
                    ? ListView.builder(
                        shrinkWrap: true, // Important for SingleChildScrollView
                        physics:
                            const NeverScrollableScrollPhysics(), // Disable nested scrolling
                        itemCount: currentUser.routes.length,
                        itemBuilder: (context, index) {
                          final route = currentUser.routes[index];
                          final DateTime startDate = route.startDate;
                          final DateTime endtDate = route.endDate;

                          String country = route.name;

                          return routeWidget(
                              index, startDate, endtDate, country);
                        },
                      )
                    : const Center(
                        child: Text(
                          "No routes added yet.",
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      ),
                // ListView.builder(
                //   shrinkWrap: true, // Important for SingleChildScrollView
                //   physics:
                //       const NeverScrollableScrollPhysics(), // Disable nested scrolling
                //   itemCount: len,
                //   itemBuilder: (context, index) {
                //     for (var user in users) {
                //       if (user.routes.isNotEmpty) {
                //         final route = user.routes[index];
                //         final DateTime startDate = route.startDate;
                //         final DateTime endtDate = route.endDate;
                //         String country = route.name;
                //         return routeWidget(index, startDate, endtDate, country);
                //       }
                //     }
                //     return null;
                //   },
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }

  int len = 0;
  getLengthofRoutes() {
    for (var user in users) {
      if (user.routes.isNotEmpty) {
        len = len + user.routes.length;
      }
    }
    setState(() {});
  }

  routeWidget(index, DateTime startdate, DateTime enddate, String country) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
          border: Border.all(
            color: const Color(0xffCECECE),
          ),
          borderRadius: BorderRadius.circular(30)),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Row(
          children: [
            text_widget(
              "${DateFormat('dd MMM').format(startdate)} - ${DateFormat('dd MMM').format(enddate)}  $country",
              fontSize: 14.sp,
              // fontWeight: FontWeight.w600
            ),
            const Spacer(),
            InkWell(
              onTap: () async {
                setState(() {
                  currentUser.routes.removeAt(index);
                });
                await Get.find<FirestoreServices>().updateUser(currentUser);
                currentUser = (await Get.find<FirestoreServices>()
                        .getUser(currentUser.id)) ??
                    UserModel();
              },
              child: Image.asset(
                "assets/icons/del.png",
                height: 2.3.h,
              ),
            )
          ],
        ),
      ),
    );
  }
}

class LocationSearchField extends StatefulWidget {
  final TextEditingController controller;

  const LocationSearchField({Key? key, required this.controller})
      : super(key: key);

  @override
  _LocationSearchFieldState createState() => _LocationSearchFieldState();
}

class _LocationSearchFieldState extends State<LocationSearchField> {
  Future<List<String>> fetchLocationSuggestions(String query) async {
    if (query.isEmpty) return [];

    try {
      List<Location> locations = await locationFromAddress(query);
      return locations
          .map((loc) => "${loc.latitude}, ${loc.longitude}")
          .toList();
    } catch (e) {
      return [];
    }
  }

  void fetchCoordinates(String selectedPlace) async {
    try {
      List<Location> locations = await locationFromAddress(selectedPlace);
      if (locations.isNotEmpty) {
        Location loc = locations.first;
        print("Latitude: ${loc.latitude}, Longitude: ${loc.longitude}");
        EasyLoading.showSuccess("Location Selected: $selectedPlace");
      } else {
        EasyLoading.showInfo("Try another place, e.g., City, Country");
      }
    } catch (e) {
      EasyLoading.showError("Error fetching location");
    }
  }

  @override
  Widget build(BuildContext context) {
    return TypeAheadField(
      // textFieldConfiguration: TextFieldConfiguration(
      //   controller: widget.controller,
      //   decoration: InputDecoration(
      //     hintText: "Enter Country or City Name",
      //     border: OutlineInputBorder(borderRadius: BorderRadius.circular(40)),
      //     filled: true,
      //     fillColor: Colors.white,
      //   ),
      // ),
      suggestionsCallback: fetchLocationSuggestions,
      itemBuilder: (context, suggestion) {
        return ListTile(
          title: Text(suggestion.toString()),
        );
      },
      onSelected: (suggestion) {
        widget.controller.text = suggestion as String;
        fetchCoordinates(suggestion);
      },
    );
  }
}
