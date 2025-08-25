import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBackgroundButton extends StatelessWidget {
  final String text;
  final String iconPath;
  final double? height;
  final double? width;
  final Color colorIcons;
  final VoidCallback? onPressed;
  final String? packageName;
  final TextStyle? titleStyle;
  final dynamic background;
  final double? cornerRadius;

  const CustomBackgroundButton({
    Key? key,
    required this.text,
    this.iconPath = "",
    required this.onPressed,
    this.width,
    this.height,
    this.colorIcons = Colors.white,
    this.packageName,
    this.titleStyle,
    this.background,
    this.cornerRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: onPressed,
        style: _buildStyleButton(),
        child: Container(
          height: height ?? 48.h,
          decoration: background != null
              ? BoxDecoration(
                  image: DecorationImage(
                      image: FileImage(background!), fit: BoxFit.fill),
                  borderRadius:
                      BorderRadius.all(Radius.circular(cornerRadius ?? 30.r)))
              : null,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildIconButton(),
              SizedBox(
                width: iconPath.isEmpty ? 0 : 10.sp,
              ),
              Text(
                text,
                style: titleStyle ??
                    TextStyle(fontSize: 16.sp, color: Colors.white),
              ),
            ],
          ),
        ));
  }

  ButtonStyle _buildStyleButton() {
    return ElevatedButton.styleFrom(
      elevation: 0,
      enableFeedback: false,
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(cornerRadius ?? 30.r),
      ),
      fixedSize: Size(width ?? 200.w, height ?? 48.h),
    );
  }

  Widget _buildIconButton() {
    return (iconPath.isNotEmpty)
        ? SvgPicture.asset(
            iconPath,
            package: packageName,
            color: colorIcons,
          )
        : const SizedBox();
  }
}
