import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/colors.dart';

Widget textFieldWithPrefixSuffuxIconAndHintText(String hintText,
    {suffixIcon,
    prefixIcon,
    TextEditingController? controller,
    int line = 1,
    bool isSuffix = false,
    bool enable = true,
    double? radius,
    double? padd,
    fillColor,
    bColor,
    mainTxtColor,
    hintColor,
    bool isPrefix = false,
    bool isNumPad = false,
    color,
    iconColor,
    bool obsecure = false,
    Function(String)? onChanged,
    Function()? onSuffix,
    FocusNode? focusNode,
    bool isSmall = false}) {
  return StatefulBuilder(
    builder: (BuildContext context, setState) {
      return TextField(
        focusNode: focusNode,
        maxLines: line,
        enabled: enable,
        obscureText: obsecure,
        controller: controller,
        keyboardType: isNumPad ? TextInputType.number : null,
        style: GoogleFonts.poppins(
            color: mainTxtColor ?? Colors.black54,
            fontSize: isSmall ? 14.sp : 15.sp),
        decoration: InputDecoration(
            hintText: hintText,
            hintStyle: GoogleFonts.poppins(
                fontSize: 13.7.sp,
                fontWeight: FontWeight.w400,
                color: hintColor ?? Color(0xffA79F9F)),
            contentPadding: EdgeInsets.symmetric(vertical: padd ?? 17),
            suffixIconConstraints: BoxConstraints(),
            suffixIcon: isSuffix
                ? Padding(
                    padding: EdgeInsets.only(right: 5.w),
                    child: InkWell(
                        onTap: () async {
                          suffixIcon == "assets/icons/filter.png"
                              ? null
                              : suffixIcon == "assets/icons/se.png"
                                  ? onSuffix
                                  : setState(() {
                                      obsecure = !obsecure;
                                    });
                        },
                        child: Image.asset(
                          suffixIcon ?? "assets/icons/eye.png",
                          height: 2.h,
                        )),
                  )
                : const SizedBox(),
            prefixIconConstraints:
                BoxConstraints(minWidth: isSmall ? 3.w : 8.w),
            prefixIcon: isPrefix
                ? Transform.flip(
                    flipX: false,
                    child: InkWell(
                      onTap: () {},
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Image.asset(
                          prefixIcon,
                          height: prefixIcon == 'assets/icons/mail.png'
                              ? 1.8.h
                              : prefixIcon == "assets/icons/link1.png" ||
                                      prefixIcon == "assets/icons/link2.png" ||
                                      prefixIcon == "assets/icons/link3.png"
                                  ? 3.h
                                  : 2.h,
                        ),
                      ),
                    ),
                  )
                : const SizedBox(),
            filled: true,
            fillColor: fillColor ?? Color(0xffF7F7F7),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 35),
                borderSide:
                    BorderSide(color: bColor ?? Color(0xffD3DEF3), width: 2)),
            disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 35),
                borderSide:
                    BorderSide(color: bColor ?? Color(0xffE6DCCD), width: 1.5)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius ?? 35),
                borderSide: BorderSide(color: MyColors.primary, width: 2))),
        onChanged: onChanged,
      );
    },
  );
}

Widget bioField(String hintText,
    {suffixIcon,
    prefixIcon,
    TextEditingController? controller,
    int line = 1,
    bool isSuffix = false,
    bool enable = true,
    double? radius,
    double? padd,
    int? clen,
    double? pad2,
    fillColor,
    bColor,
    mainTxtColor,
    hintColor,
    bool isPrefix = false,
    bool mm = false,
    bool isNumPad = false,
    color,
    iconColor,
    bool obsecure = false}) {
  return StatefulBuilder(
    builder: (BuildContext context, setState) {
      int characterCount = controller?.text.length ?? 0;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          TextField(
            maxLines: line,
            enabled: enable,
            obscureText: obsecure,
            controller: controller,
            keyboardType: isNumPad ? TextInputType.number : null,
            style: GoogleFonts.poppins(
                color: mainTxtColor ?? Colors.black54, fontSize: 15.sp),
            inputFormatters: [
              LengthLimitingTextInputFormatter(
                  clen != null ? clen - 1 : 350), // Set character limit here
            ],
            onChanged: (text) {
              setState(() {
                characterCount = text.length;
              });
            },
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: GoogleFonts.poppins(
                  fontSize: 13.7.sp,
                  fontWeight: FontWeight.w400,
                  color: hintColor ?? const Color(0xffA79F9F)),
              contentPadding: EdgeInsets.symmetric(
                  vertical: padd ?? 17, horizontal: pad2 ?? 0),
              suffixIconConstraints: BoxConstraints(minWidth: 2.w),
              suffixIcon: isSuffix
                  ? Padding(
                      padding: EdgeInsets.only(right: 5.w),
                      child: InkWell(
                          onTap: () {
                            suffixIcon == "assets/icons/filter.png"
                                ? null
                                : setState(() {
                                    obsecure = !obsecure;
                                  });
                          },
                          child: Image.asset(
                            suffixIcon ?? "assets/icons/eye.png",
                            height: 2.h,
                          )),
                    )
                  : const SizedBox(),
              prefixIconConstraints: BoxConstraints(minWidth: 2.w),
              prefixIcon: isPrefix
                  ? Transform.flip(
                      flipX: false,
                      child: InkWell(
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          child: Image.asset(
                            prefixIcon,
                            height: prefixIcon == 'assets/icons/mail.png'
                                ? 1.8.h
                                : prefixIcon == "assets/icons/link1.png" ||
                                        prefixIcon ==
                                            "assets/icons/link2.png" ||
                                        prefixIcon == "assets/icons/link3.png"
                                    ? 3.h
                                    : 2.h,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox(),
              filled: true,
              fillColor: fillColor ?? const Color(0xffF7F7F7),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius ?? 35),
                  borderSide: BorderSide(
                      color: bColor ?? const Color(0xffD3DEF3), width: 2)),
              disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius ?? 35),
                  borderSide: BorderSide(
                      color: bColor ?? const Color(0xffE6DCCD), width: 1.5)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(radius ?? 35),
                  borderSide: BorderSide(color: MyColors.primary, width: 2)),
            ),
          ),
          mm
              ? SizedBox()
              : Padding(
                  padding: const EdgeInsets.only(top: 5.0, right: 10.0),
                  child: Text(
                    "$characterCount/${clen ?? 350}",
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      color: hintColor ?? const Color(0xffA79F9F),
                    ),
                  ),
                ),
        ],
      );
    },
  );
}
