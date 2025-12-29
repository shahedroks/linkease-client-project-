import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/global.dart';

class LanguageDropdown extends StatefulWidget {
  final Color? bColors;

  const LanguageDropdown({Key? key, this.bColors = const Color(0xffFAFAFA)})
      : super(key: key);

  @override
  _LanguageDropdownState createState() => _LanguageDropdownState();
}

class _LanguageDropdownState extends State<LanguageDropdown> {
  final List<Map<String, String>> languages = [
    {
      "name": "English",
      "flag": "https://flagcdn.com/w320/gb.png",
    },
    {
      "name": "German",
      "flag": "https://flagcdn.com/w320/de.png",
    },
    {
      "name": "Spanish",
      "flag": "https://flagcdn.com/w320/es.png",
    },
  ];

  late Map<String, String> selectedLanguage;

  @override
  void initState() {
    super.initState();
    // Set the default selection based on appLanguage
    selectedLanguage = languages.firstWhere(
      (lang) =>
          lang["name"] ==
          (appLanguage == "en"
              ? "English"
              : appLanguage == "de"
                  ? "German"
                  : "Spanish"),
      orElse: () => languages[0], // Fallback to first language
    );
  }

  void _updateLanguage(LanguageController controller, String langCode) {
    controller.language = langCode;
    appLanguage = langCode;

    Get.updateLocale(Locale(
        langCode == "en"
            ? 'en'
            : langCode == "de"
                ? 'de'
                : 'es',
        langCode == "en"
            ? 'US'
            : langCode == "de"
                ? 'DE'
                : 'ES'));
    controller.update();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LanguageController>(
      init: LanguageController(),
      builder: (LanguageController con) => Theme(
        data: ThemeData(canvasColor: widget.bColors ?? const Color(0xffFAFAFA)),
        child: Container(
          height: widget.bColors == Color(0xffFAFAFA) ? 6.h : 4.h,
          padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 0.0),
          decoration: BoxDecoration(
            color: widget.bColors ?? const Color(0xffFAFAFA),
            borderRadius: BorderRadius.circular(40),
            boxShadow: widget.bColors == Color(0xffFAFAFA)
                ? null
                : [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<Map<String, String>>(
              elevation: 0,
              focusColor: Colors.transparent,
              value: selectedLanguage,
              icon: Padding(
                padding: EdgeInsets.all(
                    widget.bColors == Color(0xffFAFAFA) ? 8.0 : 0),
                child: Icon(
                  Remix.arrow_down_s_line,
                  color: widget.bColors == Color(0xffFAFAFA)
                      ? Colors.black
                      : Colors.white,
                  size: 2.h,
                ),
              ),
              onChanged: (Map<String, String>? newValue) {
                if (newValue == null) return;

                setState(() {
                  selectedLanguage = newValue;
                  appLanguage = newValue["name"] == "English"
                      ? "en"
                      : newValue["name"] == "German"
                          ? "de"
                          : "es";
                });

                _updateLanguage(con, appLanguage);
              },
              items:
                  languages.map<DropdownMenuItem<Map<String, String>>>((lang) {
                return DropdownMenuItem<Map<String, String>>(
                  value: lang,
                  child: Row(
                    children: [
                      SizedBox(
                          width:
                              widget.bColors == Color(0xffFAFAFA) ? 4.w : 2.w),
                      if (lang["flag"]!.isNotEmpty)
                        CircleAvatar(
                          backgroundColor: Colors.transparent,
                          backgroundImage: NetworkImage(lang["flag"]!),
                          radius: 1.2.h,
                        ),
                      SizedBox(
                          width:
                              widget.bColors == Color(0xffFAFAFA) ? 5.w : 2.w),
                      Text(
                        lang["name"]!,
                        style: GoogleFonts.plusJakartaSans(
                          color: widget.bColors == Color(0xffFAFAFA)
                              ? Colors.black
                              : Colors.white,
                          fontSize: widget.bColors == Color(0xffFAFAFA)
                              ? 15.sp
                              : 13.4.sp,
                          fontWeight: widget.bColors == Color(0xffFAFAFA)
                              ? FontWeight.w500
                              : FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 2.w),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}

class LanguageController extends GetxController {
  String language = "";
  LanguageController() {
    language = appLanguage;
    update();
  }
  Future<void> changeLanguage(var param1, var param2) async {
    var locale = Locale(param1, param2);

    Get.updateLocale(locale);
    update();
  }

  int? index;
}
