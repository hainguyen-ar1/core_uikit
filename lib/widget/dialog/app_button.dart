import 'package:com_uikit/theme.dart';
import 'package:com_uikit/utils/color_utils.dart';
import 'package:flutter/material.dart';
import 'package:com_uikit/button/custom_button.dart';

enum AppButtonStyle { fill, border, none }

class AppButton extends StatelessWidget {
  final AppButtonStyle style;
  final String title;
  final VoidCallback onPressed;
  final double? height;
  final double? width;
  final double? cornerRadius;
  final bool isDisable;
  final TextStyle? titleStyle;
  final Color? textColor;
  final Color? backgroundColor;
  final Color? borderColor;

  const AppButton(
      {Key? key,
      required this.style,
      required this.title,
      required this.onPressed,
      this.width = double.infinity,
      this.height = 48,
      this.cornerRadius = 24,
      this.isDisable = false,
      this.titleStyle,
      this.textColor,
      this.backgroundColor,
      this.borderColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    var textColor = Colors.transparent;
    var backgroundColor = Colors.transparent;
    var borderColor = Colors.transparent;

    switch (style) {
      case AppButtonStyle.fill:
        textColor = textColor ?? white;
        backgroundColor = backgroundColor ??
            (isDisable
                ? const Color(0xffbdbdbd)
                : ThemeProvider.instance.primaryColor);
        borderColor = borderColor ?? Colors.transparent;
        break;
      case AppButtonStyle.border:
        textColor = textColor ??
            (isDisable
                ? const Color(0xffbdbdbd)
                : ThemeProvider.instance.primaryColor);
        backgroundColor = backgroundColor ?? darkGrey;
        borderColor = borderColor ??
            (isDisable
                ? const Color(0xffbdbdbd)
                : ThemeProvider.instance.primaryColor);
        break;
      case AppButtonStyle.none:
        textColor = textColor ?? Colors.white;
        backgroundColor = backgroundColor ?? Colors.transparent;
        borderColor = borderColor ?? Colors.transparent;
        break;
    }

    return CustomButton(
      text: title,
      colorBackground: backgroundColor,
      onPressed: isDisable ? null : onPressed,
      titleStyle: (titleStyle ?? ThemeProvider.instance.textStyleMed16)
          .copyWith(color: textColor),
      colorBorder: borderColor,
      width: width ?? 0,
      height: height ?? 0,
      cornerRadius: cornerRadius ?? 0,
    );
  }
}
