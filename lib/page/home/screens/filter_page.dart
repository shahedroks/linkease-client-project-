import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';
import 'package:traveler/page/auth/profile_detail.dart';
import 'package:traveler/widgets/custom_button.dart';
import 'package:traveler/widgets/ontap.dart';
import 'package:traveler/widgets/txt_field.dart';
import 'package:traveler/widgets/txt_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:collection/collection.dart'; // Add this at the top

class FilterPage extends StatefulWidget {
  Map<String, dynamic>? filters;
  FilterPage(this.filters, {Key? key}) : super(key: key);

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  @override
  void initState() {
    super.initState();

    if (widget.filters != null) {
      selectedGender = widget.filters!['gender'];
      selectedCountry = widget.filters!['country'];
      selectedInterest = widget.filters!['interest'];
      selectedAccommodation = widget.filters!['accommodation'];
      selectedLookingFor = widget.filters!['lookingFor'];
      selectedRegion = widget.filters!['regions']; // Fixed: Consistent naming
      selectedLanguage = widget.filters!['language'];
      selectedKids = widget.filters!['kids'];
      visitedCountry = widget.filters!['visitedCountry'];
      friends = widget.filters!['friends'] ?? false;

      if (widget.filters!['userAge'] is List &&
          widget.filters!['userAge'].length == 2) {
        userAge = RangeValues(
          (widget.filters!['userAge'][0] as num).toDouble(),
          (widget.filters!['userAge'][1] as num).toDouble(),
        );
      }

      if (widget.filters!['kidsAge'] is List &&
          widget.filters!['kidsAge'].length == 2) {
        _rangeValues = RangeValues(
          (widget.filters!['kidsAge'][0] as num).toDouble(),
          (widget.filters!['kidsAge'][1] as num).toDouble(),
        );
      }
      print(widget.filters!['startDate']);
      if (widget.filters!['customStartDate'] != null) {
        startDate = widget.filters!['customStartDate'] is String
            ? DateTime.parse(widget.filters!['customStartDate'])
            : widget.filters!['customStartDate'];
      }
      if (widget.filters!['customEndDate'] != null) {
        endDate = widget.filters!['customEndDate'] is String
            ? DateTime.parse(widget.filters!['customEndDate'])
            : widget.filters!['customEndDate'];
      }
    }

    areFiltersCleared();
  }

  bool areFiltersCleared() {
    return widget.filters != null &&
        widget.filters!['gender'] == null &&
        widget.filters!['country'] == null &&
        widget.filters!['interest'] == null &&
        widget.filters!['accommodation'] == null &&
        widget.filters!['lookingFor'] == null &&
        widget.filters!['regions'] == null && // Fixed: Match initState key
        widget.filters!['customStartDate'] == null &&
        widget.filters!['customEndDate'] == null &&
        widget.filters!['showFriends'] == false &&
        widget.filters!['language'] == null &&
        widget.filters!['kids'] == null &&
        widget.filters!['visitedCountry'] == null && // Added missing check
        listEquals(widget.filters!['userAge'], [18.0, 100.0]) &&
        listEquals(widget.filters!['kidsAge'], [0.0, 18.0]);
  }

  void clearFilters() {
    widget.filters = {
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

    setState(() {
      selectedGender = null;
      selectedCountry = null;
      selectedInterest = null;
      selectedAccommodation = null;
      selectedLookingFor = null;
      selectedRegion = null;
      selectedLanguage = null;
      selectedKids = null;
      visitedCountry = null;
      friends = false;
      userAge = const RangeValues(18.0, 100.0);
      _rangeValues = const RangeValues(0.0, 18.0);
      startDate = null;
      endDate = null;
    });
  }

  final List<String> gender = ["Male", "Female", "Other"];
  final List<String> kids = ["1", "2", "3", "4", "5"];

  final List<String> country = [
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
  final List<String> interests = [
    "Adventure (Hiking, Biking, Rafing",
    "Culture (Museums, Historical Sites)",
    "Relaxation (Beaches, Spas)",
    "Nature (National Parks, Wildlife)",
    "Food & Drink (Local Cuisine, Wine Tours)",
    "City Life (Shopping, Nightlife)",
    "Spiritual & Wellness (Retreats, Meditation)",
    "Family-Friendly Activities",
    "Sports (Skiing, Surfing, Golf)",
    "Technology & Innovation (Visiting Tech Hubs, Conferences)",
  ];
  final List<String> accommodation = [
    "Hotels",
    "Hostels",
    "Luxury Resorts",
    "Camping/Outdoor",
    "Vacation Rentals (Airbnb, etc.)",
    "Couchsurfing",
    "Boutique Hotels",
    "Doesn't Matter / I'm Open to Anything",
  ];
  final List<String> lookingFor = [
    "Friend",
    "Love",
    "Family",
  ];
  final List<String> regions = [
    "North America",
    "Europe",
    "Asia",
    "South America",
    "Africa",
    "Oceania",
    "Middle East",
    "Remote Destinations",
  ];
  final List<String> language = [
    "English",
    "German",
    "Spanish",
    "French",
    "Other",
  ];
  RangeValues _rangeValues = const RangeValues(0, 18);
  RangeValues userAge = const RangeValues(18, 100);
  bool friends = false;
  String? selectedGender;
  String? selectedCountry;
  String? selectedInterest;
  String? selectedAccommodation;
  String? selectedLookingFor;
  String? selectedRegion;
  String? selectedLanguage;
  String? selectedKids;
  String? visitedCountry;
  DateTime? startDate;
  DateTime? endDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12),
          child: SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    onPress(
                        ontap: () {
                          if (!isDefaultFilters(widget.filters)) {
                            Get.back(result: null);
                          } else {
                            Get.back(result: {
                              "gender": selectedGender,
                              'visitedCountry': visitedCountry,
                              "country": selectedCountry,
                              "interest": selectedInterest,
                              "accommodation": selectedAccommodation,
                              "lookingFor": selectedLookingFor,
                              "regions": selectedRegion,
                              "customStartDate": startDate,
                              "customEndDate": endDate, "showFriends": friends,
                              "language": selectedLanguage,
                              "kids":
                                  selectedKids, //can be 1 child or 2 children or 3 children
                              "userAge": [userAge.start, userAge.end], // 2,5
                              "kidsAge": [
                                _rangeValues.start,
                                _rangeValues.end
                              ], //22,38
                            });
                          }
                        },
                        child: Image.asset(
                          "assets/icons/back.png",
                          height: 2.h,
                        )),
                    const Spacer(),
                    text_widget(
                      "Filters".tr,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                true
                    ? Row(
                        children: [
                          const Spacer(),
                          InkWell(
                            onTap: () {
                              clearFilters();
                              widget.filters = null;
                              setState(() {});
                            },
                            child: text_widget(
                              "Clear All".tr,
                              color: MyColors.black,
                              decoration: TextDecoration.underline,
                              decorationColor: MyColors.black,
                              fontSize: 14.5.sp,
                            ),
                          ),
                        ],
                      )
                    : const SizedBox(),
                SizedBox(height: 1.h),
                widget.filters != null
                    ? SizedBox(height: 1.h)
                    : const SizedBox(),
                Divider(
                  color: Colors.grey.withOpacity(0.2),
                ),
                SizedBox(height: 3.h),
                text_widget("Select Gender".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 1.5.h),
                customDropDown(gender, "Select Gender", selectedGender, (val) {
                  setState(() {
                    selectedGender = val;
                  });
                }),
                SizedBox(height: 3.h),
                text_widget("Country of Origin".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 1.5.h),
                customDropDown(
                    country, "I have no preferences", selectedCountry, (val) {
                  setState(() {
                    selectedCountry = val;
                  });
                }),
                SizedBox(height: 3.h),
                text_widget("Interest".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 1.5.h),
                customDropDown(
                    interests, "I have no preferences", selectedInterest,
                    (val) {
                  setState(() {
                    selectedInterest = val;
                  });
                }),
                SizedBox(height: 3.h),
                text_widget("Accommodation Prefer ".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 1.5.h),
                customDropDown(accommodation, "I have no preferences",
                    selectedAccommodation, (val) {
                  setState(() {
                    selectedAccommodation = val;
                  });
                }),
                SizedBox(height: 3.h),
                text_widget("Looking For".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 1.5.h),
                customDropDown(
                    lookingFor, "I have no preferences", selectedLookingFor,
                    (val) {
                  setState(() {
                    selectedLookingFor = val;
                  });
                }),
                SizedBox(height: 3.h),
                text_widget("Regions to Explore".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 1.5.h),
                customDropDown(regions, "I have no preferences", selectedRegion,
                    (val) {
                  setState(() {
                    selectedRegion = val;
                  });
                }),
                SizedBox(height: 3.h),
                text_widget("Language".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 1.5.h),
                customDropDown(
                    language, "I have no preferences", selectedLanguage, (val) {
                  setState(() {
                    selectedLanguage = val;
                  });
                }),
                SizedBox(height: 3.h),
                text_widget("Visited Country".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 1.5.h),
                customDropDown(country, "I have no preferences", visitedCountry,
                    (val) {
                  setState(() {
                    visitedCountry = val;
                  });
                }),
                SizedBox(height: 3.h),
                text_widget("Kids".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 1.5.h),
                customDropDown(kids, "I have no preferences", selectedKids,
                    (val) {
                  setState(() {
                    selectedKids = val;
                  });
                }),
                SizedBox(height: 3.h),
                text_widget("Custom Dates".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 1.5.h),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () async {
                          startDate = await showDatePicker(
                            context: context,
                            locale: const Locale(
                                "de", "DE"), // Set locale to German
                            builder: (BuildContext context, Widget? child) {
                              return Theme(
                                data: ThemeData.light().copyWith(
                                  primaryColor:
                                      const Color(0xFF02B5C1), // Primary color
                                  colorScheme: const ColorScheme.light(
                                    primary: Color(
                                        0xFF02B5C1), // Header background color
                                    onPrimary:
                                        Colors.white, // Header text color
                                    surface: Colors.white, // Background color
                                    onSurface: Colors.black, // Date text color
                                  ),
                                  dialogBackgroundColor: Colors
                                      .white, // Background color of the dialog
                                ),
                                child: child!,
                              );
                            },
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1950, 8),
                            lastDate: DateTime(2101),
                          );
                          setState(() {});
                        },
                        child: textFieldWithPrefixSuffuxIconAndHintText(
                          "Start".tr,
                          isSmall: true,
                          controller: TextEditingController(
                              text: startDate == null
                                  ? "Start"
                                  : DateFormat('dd/MM/yyyy')
                                      .format(startDate!)),
                          fillColor: Colors.white,
                          mainTxtColor: Colors.black,
                          obsecure: false,
                          enable: false,
                          radius: 30,
                          hintColor: const Color(0xff1E1E1E),
                          isSuffix: true,
                          suffixIcon: "assets/images/dob.png",
                          bColor: const Color(0xffDFDFDF),
                        ),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      "to",
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.normal,
                        color: MyColors.black, // Same color as track and thumb
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: InkWell(
                        onTap: () async {
                          endDate = await showDatePicker(
                            context: context,
                            locale: const Locale(
                                "de", "DE"), // Set locale to German
                            builder: (BuildContext context, Widget? child) {
                              return Theme(
                                data: ThemeData.light().copyWith(
                                  primaryColor:
                                      const Color(0xFF02B5C1), // Primary color
                                  colorScheme: const ColorScheme.light(
                                    primary: Color(
                                        0xFF02B5C1), // Header background color
                                    onPrimary:
                                        Colors.white, // Header text color
                                    surface: Colors.white, // Background color
                                    onSurface: Colors.black, // Date text color
                                  ),
                                  dialogBackgroundColor: Colors
                                      .white, // Background color of the dialog
                                ),
                                child: child!,
                              );
                            },
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1950, 8),
                            lastDate: DateTime(2101),
                          );
                          setState(() {});
                        },
                        child: textFieldWithPrefixSuffuxIconAndHintText(
                          "End".tr,
                          isSmall: true,
                          controller: TextEditingController(
                              text: endDate == null
                                  ? "End"
                                  : DateFormat('dd/MM/yyyy').format(endDate!)),
                          fillColor: Colors.white,
                          mainTxtColor: Colors.black,
                          obsecure: false,
                          enable: false,
                          radius: 30,
                          hintColor: const Color(0xff1E1E1E),
                          isSuffix: true,
                          suffixIcon: "assets/images/dob.png",
                          bColor: const Color(0xffDFDFDF),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                text_widget("Kids Age".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 3.5.h),
                StatefulBuilder(
                  builder: (BuildContext context, StateSetter setState) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: 3.0,
                            trackShape: const RoundedRectSliderTrackShape(),
                            activeTrackColor: MyColors
                                .primary1, // Keep active track color same
                            inactiveTrackColor: const Color(
                                0xffE8E9F1), // Keep inactive track color same
                            thumbColor: MyColors
                                .primary, // Keep thumb (head) color same
                            thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius:
                                    6.0), // Slightly larger for visibility
                            overlayColor: MyColors.primary1.withOpacity(0.2),
                            overlayShape: const RoundSliderOverlayShape(
                                overlayRadius: 8.0),
                            activeTickMarkColor: Colors.transparent,
                            inactiveTickMarkColor: Colors.transparent,
                            valueIndicatorColor:
                                MyColors.primary1, // Keep value indicator same
                            valueIndicatorTextStyle: const TextStyle(
                                color: Colors.white, fontSize: 13.0),
                            showValueIndicator:
                                ShowValueIndicator.never, // Always show values
                          ),
                          child: RangeSlider(
                            min: 0,
                            max: 18,
                            values: _rangeValues,
                            divisions: 150,
                            labels: RangeLabels(
                              _rangeValues.start.round().toString(),
                              _rangeValues.end.round().toString(),
                            ),
                            onChanged: (RangeValues values) {
                              setState(() {
                                _rangeValues = values;
                              });
                            },
                          ),
                        ),
                        const SizedBox(height: 6.0), // Minimal space
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${_rangeValues.start.round()} years old",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.normal,
                                color: MyColors
                                    .black, // Same color as track and thumb
                              ),
                            ),
                            Text(
                              "to",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.normal,
                                color: MyColors
                                    .black, // Same color as track and thumb
                              ),
                            ),
                            Text(
                              "${_rangeValues.end.round()} years old",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.normal,
                                color: MyColors
                                    .black, // Same color as track and thumb
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: 3.h),
                text_widget("Traveler Age".tr,
                    fontSize: 14.sp, fontWeight: FontWeight.w600),
                SizedBox(height: 3.5.h),
                StatefulBuilder(
                  builder: (BuildContext context, StateSetter setState) {
                    return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              trackHeight: 3.0,
                              trackShape: const RoundedRectSliderTrackShape(),
                              activeTrackColor: MyColors
                                  .primary1, // Keep active track color same
                              inactiveTrackColor: const Color(
                                  0xffE8E9F1), // Keep inactive track color same
                              thumbColor: MyColors
                                  .primary, // Keep thumb (head) color same
                              thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius:
                                      6.0), // Slightly larger for visibility
                              overlayColor: MyColors.primary1.withOpacity(0.2),
                              overlayShape: const RoundSliderOverlayShape(
                                  overlayRadius: 8.0),
                              activeTickMarkColor: Colors.transparent,
                              inactiveTickMarkColor: Colors.transparent,
                              valueIndicatorColor: MyColors
                                  .primary1, // Keep value indicator same
                              valueIndicatorTextStyle: const TextStyle(
                                  color: Colors.white, fontSize: 13.0),
                              showValueIndicator: ShowValueIndicator
                                  .never, // Always show values
                            ),
                            child: RangeSlider(
                              min: 18,
                              max: 100,
                              values: userAge,
                              divisions: 150,
                              labels: RangeLabels(
                                userAge.start.round().toString(),
                                userAge.end.round().toString(),
                              ),
                              onChanged: (RangeValues values) {
                                setState(() {
                                  userAge = values;
                                });
                              },
                            ),
                          ),
                          const SizedBox(height: 6.0), // Minimal space
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "${userAge.start.round()} years old",
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.normal,
                                      color: MyColors.black),
                                ),
                                Text(
                                  "to",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.normal,
                                    color: MyColors
                                        .black, // Same color as track and thumb
                                  ),
                                ),
                                Text("${userAge.end.round()} years old",
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.normal,
                                        color: MyColors.black))
                              ])
                        ]);
                  },
                ),
                SizedBox(height: 3.h),
                Row(
                  children: [
                    text_widget("Show Friends Only",
                        fontSize: 15.sp, fontWeight: FontWeight.w500),
                    const Spacer(),
                    Transform.scale(
                      scale: 0.7,
                      child: Switch(
                          value: friends,
                          inactiveTrackColor: Colors.white,
                          activeTrackColor: MyColors.primary1,
                          onChanged: (value) {
                            setState(() {
                              friends = value;
                            });
                          }),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
                gradientButton(
                  "Apply".tr,
                  font: 16,
                  txtColor: MyColors.white,
                  ontap: () {
                    Get.back(result: {
                      "gender": selectedGender,
                      'visitedCountry': visitedCountry,
                      "country": selectedCountry,
                      "interest": selectedInterest,
                      "accommodation": selectedAccommodation,
                      "lookingFor": selectedLookingFor,
                      "regions": selectedRegion,
                      "customStartDate": startDate,
                      "customEndDate": endDate, "showFriends": friends,
                      "language": selectedLanguage,
                      "kids":
                          selectedKids, //can be 1 child or 2 children or 3 children
                      "userAge": [userAge.start, userAge.end], // 2,5
                      "kidsAge": [_rangeValues.start, _rangeValues.end], //22,38
                    });
                  },
                  isGrediant: false,
                  width: 90,
                  radius: BorderRadius.circular(40),
                  height: 6,
                  isColor: true,
                  clr: MyColors.primary,
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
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
