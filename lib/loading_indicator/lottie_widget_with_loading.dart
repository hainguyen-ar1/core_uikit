import 'package:com_uikit/loading_indicator/lottie_loading_indicator.dart';
import 'package:flutter/material.dart';

class LottieWidgetWithLoading extends StatefulWidget {
  final Widget mainWidget;
  final bool isShowLoading;
  final String? lottieFilePath;
  final Size? size;

  const LottieWidgetWithLoading(
      {Key? key,
      required this.mainWidget,
      required this.isShowLoading,
      this.lottieFilePath,
      this.size})
      : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _LottieWidgetWithLoadingState();
  }
}

class _LottieWidgetWithLoadingState extends State<LottieWidgetWithLoading> {
  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      widget.mainWidget,
      widget.isShowLoading
          ? Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              color: Colors.grey.withOpacity(0.5),
              child: Center(
                child: LottieLoadingIndicator(
                  jsonFilePath: widget.lottieFilePath,
                  size: widget.size,
                ),
              ),
            )
          : const SizedBox()
    ]);
  }
}
