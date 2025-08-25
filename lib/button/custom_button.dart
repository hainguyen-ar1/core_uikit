import 'package:com_uikit/uikit.dart';
import 'package:flutter/material.dart';

enum CustomButtonStyle { plain, border, link }

class CustomButton extends StatelessWidget {
  final String text;
  final String iconPath;
  final IconData? icon;
  final Color colorBackground;
  final Color? shadowColor;
  final Color colorBorder;
  final double? height;
  final CustomButtonStyle style;
  final double? width;
  final double? cornerRadius;
  final Color colorIcons;
  final VoidCallback? onPressed;
  final String? packageName;
  final TextStyle? titleStyle;
  final bool? isDisable;
  final String suffixIconPath;
  final IconData? suffixIcon;
  final MainAxisAlignment innerAlignment;
  const CustomButton(
      {Key? key,
      required this.text,
      this.iconPath = "",
      this.icon,
      this.style = CustomButtonStyle.plain,
      required this.colorBackground,
      required this.onPressed,
      this.colorBorder = Colors.transparent,
      this.width,
      this.height = 50,
      this.shadowColor,
      this.cornerRadius,
      this.colorIcons = Colors.white,
      this.packageName,
      this.titleStyle,
      this.isDisable = false,
      this.suffixIconPath = '',
      this.suffixIcon,
      this.innerAlignment = MainAxisAlignment.center})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    var isClick = false;
    return ElevatedButton(
        onPressed: () {
          if (isDisable == false) {
            if (!isClick) {
              onPressed?.call();
              isClick = true;
              Future.delayed(const Duration(milliseconds: 1000), () {
                isClick = false;
              });
            }
          }
        },
        style: _buildStyleButton(style),
        child: SizedBox(
          height: height,
          child: Row(
            mainAxisAlignment: innerAlignment,
            children: [
              if (icon != null || iconPath.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: _buildIconButton(),
                ),
              Text(
                text,
                style: _buildTitleStyle(style),
              ),
              if (suffixIcon != null || suffixIconPath.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: _buildSuffixIconButton(),
                ),
            ],
          ),
        ));
  }

  TextStyle _buildTitleStyle(CustomButtonStyle style) {
    switch (style) {
      case CustomButtonStyle.link:
        return isDisable == true
            ? (titleStyle?.copyWith(color: darkGrey) ??
                TextStyle(
                    fontSize: 16.sp,
                    color: white,
                    decoration: TextDecoration.underline))
            : (titleStyle ??
                TextStyle(
                    fontSize: 16.sp,
                    color: Colors.white,
                    decoration: TextDecoration.underline));
      default:
        return isDisable == true
            ? (titleStyle?.copyWith(color: darkGrey) ??
                TextStyle(fontSize: 16.sp, color: darkGrey))
            : (titleStyle ?? TextStyle(fontSize: 16.sp, color: Colors.white));
    }
  }

  ButtonStyle _buildStyleButton(CustomButtonStyle style) {
    switch (style) {
      case CustomButtonStyle.plain:
        return ElevatedButton.styleFrom(
            elevation: colorBackground == Colors.transparent ? 0 : null,
            backgroundColor: isDisable == false ? colorBackground : Colors.grey,
            // disabledForegroundColor: Colors.grey,
            disabledBackgroundColor: Colors.grey.withOpacity(0.7),
            enableFeedback:
                colorBackground == Colors.transparent ? false : null,
            shadowColor: shadowColor,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                width: 1.0,
                color: isDisable == false ? colorBorder : Colors.transparent,
              ),
              borderRadius: BorderRadius.circular(cornerRadius ?? 30.r),
            ));
      default:
        return ElevatedButton.styleFrom(
            elevation: colorBackground == Colors.transparent ? 0 : null,
            disabledBackgroundColor:
                isDisable == false ? colorBackground : Colors.transparent,
            backgroundColor: colorBackground,
            enableFeedback:
                colorBackground == Colors.transparent ? false : null,
            shadowColor: shadowColor,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                width: 1.0,
                color: isDisable == true ? Colors.grey : colorBorder,
              ),
              borderRadius: BorderRadius.circular(cornerRadius ?? 30.r),
            ));
    }

    // fixedSize: Size((width), height));
  }

  Widget _buildIconButton() {
    if (icon != null) {
      return Icon(
        icon,
        color: colorIcons,
      );
    }
    return (iconPath.isNotEmpty)
        ? SvgPicture.asset(
            iconPath,
            package: packageName,
            color: colorIcons,
          )
        : const SizedBox();
  }

  Widget _buildSuffixIconButton() {
    if (suffixIcon != null) {
      return Icon(
        suffixIcon,
        color: colorIcons,
      );
    }
    return (suffixIconPath.isNotEmpty)
        ? SvgPicture.asset(
            suffixIconPath,
            package: packageName,
            color: colorIcons,
          )
        : const SizedBox();
  }
}
