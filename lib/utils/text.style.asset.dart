import 'package:flutter/material.dart';

class MyTextStyle {
  static const double lineHeightDefault = 1.2;
  static const TextStyle titleIconStyle = TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      height: 1.5,
      textBaseline: TextBaseline.ideographic);

  static TextStyle weight400With({required double size, double? lineHeight}) {
    return TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: size,
      height: lineHeight != null ? lineHeight / size : lineHeightDefault,
    );
  }

  static TextStyle weight500With({required double size, double? lineHeight}) {
    return TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: size,
      height: lineHeight != null ? lineHeight / size : lineHeightDefault,
    );
  }

  static TextStyle weight600With({required double size, double? lineHeight}) {
    return TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: size,
      height: lineHeight != null ? lineHeight / size : lineHeightDefault,
    );
  }

  static TextStyle weight700With({required double size, double? lineHeight}) {
    return TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: size,
      height: lineHeight != null ? lineHeight / size : lineHeightDefault,
    );
  }

  //weight800With
  static TextStyle weight800With({required double size, double? lineHeight}) {
    return TextStyle(
      fontWeight: FontWeight.w800,
      fontSize: size,
      height: lineHeight != null ? lineHeight / size : lineHeightDefault,
    );
  }

  //weight900With
  static TextStyle weight900With({required double size, double? lineHeight}) {
    return TextStyle(
      fontWeight: FontWeight.w900,
      fontSize: size,
      height: lineHeight != null ? lineHeight / size : lineHeightDefault,
    );
  }
}
