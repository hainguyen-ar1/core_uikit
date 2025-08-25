import 'package:com_uikit/theme.dart';
import 'package:com_uikit/utils/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:com_uikit/utils/color_utils.dart';

dashlineInputDecoration(String? hintText, String? errorMsg,
    {Widget? suffixIcon}) {
  return InputDecoration(
      // contentPadding: const EdgeInsets.all(20),
      labelStyle: TextStyle(color: darkGrey),
      focusedBorder:
          UnderlineInputBorder(borderSide: BorderSide(color: darkGrey)),
      enabledBorder: UnderlineInputBorder(
          borderSide:
              BorderSide(color: (errorMsg == null) ? disableGrey : Colors.red)),
      hintText: hintText,
      hintStyle: ThemeProvider.instance.textStyleBold14
          .copyWith(color: disableGrey, fontWeight: FontWeight.normal),
      suffixIcon: suffixIcon);
}

dynamicUserInputDecoration(
    Widget? leftWidget, String? hintText, String? errorMsg) {
  return InputDecoration(
      contentPadding: EdgeInsets.only(top: 12.h),
      labelStyle: TextStyle(color: darkGrey),
      focusedBorder: InputBorder.none,
      enabledBorder: InputBorder.none,
      hintText: hintText,
      prefixIcon: leftWidget,
      hintStyle: ThemeProvider.instance.textStyleBold18
          .copyWith(color: disableGrey, fontWeight: FontWeight.normal));
}

dashlineLabelInputDecoration(
    String? hintText, String? errorMsg, String? hintLabel) {
  return InputDecoration(
      // contentPadding: const EdgeInsets.all(20),
      labelStyle: TextStyle(color: darkGrey),
      focusedBorder:
          UnderlineInputBorder(borderSide: BorderSide(color: darkGrey)),
      enabledBorder: UnderlineInputBorder(
          borderSide:
              BorderSide(color: (errorMsg == null) ? disableGrey : Colors.red)),
      hintText: hintText,
      labelText: hintLabel,
      floatingLabelStyle: ThemeProvider.instance.textStyleBold18,
      hintStyle: ThemeProvider.instance.textStyleBold14
          .copyWith(color: disableGrey, fontWeight: FontWeight.normal));
}

commonInputDecoration(
    {Widget? prefixIcon,
    String? hintText,
    String? errorMsg,
    double borderRadius = kBigInputBorderRadius}) {
  return InputDecoration(
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      prefixIcon: prefixIcon,
      fillColor: white,
      focusColor: white,
      filled: true,
      labelStyle: TextStyle(color: darkGrey),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: darkGrey)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide:
              BorderSide(color: (errorMsg == null) ? disableGrey : Colors.red)),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      labelText: hintText,
      floatingLabelStyle: ThemeProvider.instance.textStyleMed18,
      hintText: hintText,
      hintStyle: ThemeProvider.instance.textStyleBold14
          .copyWith(color: disableGrey, fontWeight: FontWeight.normal));
}

passwordInputDecoration(Widget? prefixIcon, String? hintText, String? errorMsg,
    {Widget? suffixIcon, double borderRadius = kBigInputBorderRadius}) {
  return InputDecoration(
      contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      prefixIcon: prefixIcon,
      labelStyle: TextStyle(color: darkGrey),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: darkGrey)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide:
              BorderSide(color: (errorMsg == null) ? disableGrey : Colors.red)),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      labelText: hintText,
      floatingLabelStyle: ThemeProvider.instance.textStyleMed18,
      hintText: hintText,
      hintStyle: ThemeProvider.instance.textStyleBold14
          .copyWith(color: disableGrey, fontWeight: FontWeight.normal),
      suffixIcon: suffixIcon);
}

searchInputDecoration(
    {Widget? prefixIcon,
    String? hintText,
    String? errorMsg,
    Widget? suffixIcon,
    double borderRadius = kBigInputBorderRadius}) {
  return InputDecoration(
      contentPadding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 10.h),
      prefixIcon: prefixIcon,
      labelStyle: TextStyle(color: darkGrey),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: darkGrey)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide:
              BorderSide(color: (errorMsg == null) ? disableGrey : Colors.red)),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      hintText: hintText,
      hintStyle: ThemeProvider.instance.textStyleBold14
          .copyWith(color: disableGrey, fontWeight: FontWeight.normal),
      suffixIcon: suffixIcon);
}

dateTimeInputDecoration(String? hintText,
    {double radius = kLargeInputBorderRadius,
    Color? borderColor,
    Widget? suffixIcon}) {
  return InputDecoration(
      // filled: true,
      // fillColor: thirdAppColor.withAlpha(50),
      contentPadding: EdgeInsets.all(10.w),
      labelStyle: TextStyle(color: darkGrey),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
            width: 1,
            color: borderColor ?? disableGrey,
            style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(radius),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
            width: 1,
            color: borderColor ?? disableGrey,
            style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(radius),
      ),
      border: OutlineInputBorder(
        borderSide: BorderSide(
            width: 1,
            color: borderColor ?? disableGrey,
            style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(radius),
      ),
      hintText: hintText,
      hintStyle: ThemeProvider.instance.textStyleBold14
          .copyWith(color: darkGrey, fontWeight: FontWeight.normal),
      suffixIcon: suffixIcon);
}

BoxDecoration commonBorderDecoration({bool hasFocus = false}) {
  return BoxDecoration(
      borderRadius: BorderRadius.circular(kBigInputBorderRadius),
      color: Colors.white,
      border: commonBorder(hasFocus));
}

Border commonBorder(bool hasFocus) {
  if (hasFocus) {
    return Border.all(color: ThemeProvider.instance.primaryColor, width: 1.w);
  }
  return Border.all(color: HexColor.fromHex('#F4F4F4'), width: 1.w);
}
