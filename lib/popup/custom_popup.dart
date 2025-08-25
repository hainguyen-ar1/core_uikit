import 'package:com_uikit/uikit.dart';
import 'package:flutter/material.dart';

class CustomPopup extends StatelessWidget {
  final UIKITImageResource? networkImage;
  final String? imagePath;
  final String? lottieFile;
  final EdgeInsets? padding;
  final String title;
  final Size? iconSize;
  final String? subTitle;
  final List<Widget> buttons;
  final String? packageName;
  final TextStyle? titleStyle;
  final TextStyle? subTitleStyle;

  const CustomPopup(
      {Key? key,
      this.imagePath,
      this.networkImage,
      this.lottieFile,
      this.padding,
      required this.title,
      this.subTitle,
      required this.buttons,
      this.titleStyle,
      this.subTitleStyle,
      this.packageName,
      this.iconSize})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('popupContent'),
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16), color: Colors.white),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (title.isNotEmpty == true)
              Padding(
                padding: EdgeInsets.only(top: 10.h, bottom: 20.h),
                child: Text(title,
                    key: const Key('lblPopupTitle'),
                    style: titleStyle ??
                        TextStyle(
                            color: const Color(0xff306EDF),
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center),
              ),
            networkImage != null
                ? (networkImage?.isNetworkImage == true
                    ? CachedNetworkImage(
                        imageUrl: networkImage?.networkUrl ?? '',
                        // width: iconSize?.width ?? 82.w,
                        // height: iconSize?.height ?? 82.h,
                        fit: BoxFit.contain,
                        width: iconSize?.width,
                        height: iconSize?.height,
                      )
                    : Image.asset(
                        networkImage?.localPath ?? '',
                        fit: BoxFit.contain,
                        width: iconSize?.width,
                        height: iconSize?.height,
                      ))
                : imagePath != null
                    ? SvgPicture.asset(
                        imagePath!,
                        package: packageName,
                        width: iconSize?.width ?? 82.w,
                        height: iconSize?.height ?? 82.h,
                      )
                    : (lottieFile != null)
                        ? Lottie.asset(
                            lottieFile!,
                            repeat: true,
                            reverse: true,
                            animate: true,
                            package: packageName,
                            width: iconSize?.width ?? 300.w,
                            height: iconSize?.height ?? 180.h,
                          )
                        : const SizedBox(),

            if (subTitle?.isNotEmpty == true)
              Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: Text(
                  subTitle ?? "",
                  key: const Key('lblPopupSubTitle'),
                  textAlign: TextAlign.center,
                  style: subTitleStyle ??
                      TextStyle(
                          color: const Color(0xff3d3d3d), fontSize: 13.sp),
                ),
              ),
            // if (buttons.isNotEmpty) _buildButton()
            if (buttons.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(top: 10.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  // crossAxisAlignment: CrossAxisAlignment.end,
                  children: buttons
                      .map((e) => e is SizedBox
                          ? Padding(
                              padding: EdgeInsets.all(8.w),
                              child: e,
                            )
                          : Expanded(
                              child: Padding(
                                padding: EdgeInsets.all(8.w),
                                child: e,
                              ),
                            ))
                      .toList(),
                ),
              )
          ],
        ),
      ),
    );
  }
}
