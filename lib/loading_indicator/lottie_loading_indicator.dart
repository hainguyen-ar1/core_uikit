import 'package:com_uikit/gen/assets.gen.dart';
import 'package:com_uikit/utils/constant.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LottieLoadingIndicator extends StatelessWidget {
  final String? jsonFilePath;
  final Size? size;

  const LottieLoadingIndicator({Key? key, this.jsonFilePath, this.size})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return const CircularProgressIndicator();
    }
    var filePath = jsonFilePath ?? Assets.lotties.lottieLoading;
    var package = jsonFilePath != null ? null : packageName;
    return Lottie.asset(filePath,
        package: package,
        repeat: true,
        reverse: false,
        animate: true,
        width: size?.width ?? 150.w,
        height: size?.width ?? 150.h);
  }
}
