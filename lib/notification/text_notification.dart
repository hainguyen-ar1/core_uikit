// import 'package:flutter/material.dart';
// import 'package:functional_widget_annotation/functional_widget_annotation.dart';
// import 'package:styled_widget/styled_widget.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_styled_toast/flutter_styled_toast.dart';

// part 'text_notification.g.dart';

// @swidget
// Widget textNotification(
//     BuildContext context, String content, TextStyle textStyle,
//     {VoidCallback? onSwipeUp, VoidCallback? onTap}) {
//   return Container(
//     margin: EdgeInsets.symmetric(horizontal: 16.0.w),
//     decoration: ShapeDecoration(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(4.0.w),
//       ),
//       color: Colors.white,
//     ),
//     child: IntrinsicHeight(
//         child: [
//       Container(width: 4.w).decorated(
//           borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(4.w), bottomLeft: Radius.circular(4.w)),
//           color: const Color(0xff52e1db)),
//       Text(content, style: textStyle)
//           .padding(vertical: 12.h, left: 10.w, right: 6.w)
//           .flexible()
//     ].toRow()),
//   ).gestures(
//       onVerticalDragUpdate: (DragUpdateDetails details) {
//         int sensitivity = 8;
//         if (details.delta.dy < sensitivity) {
//           if (onSwipeUp != null) {
//             onSwipeUp();
//           } else {
//             ToastManager().dismissAll(showAnim: true);
//           }
//         }
//       },
//       onTap: onTap);
// }

// showDefaultTextNotification(
//     BuildContext context, String content, TextStyle textStyle,
//     {VoidCallback? onSwipeup, VoidCallback? onTap}) {
//   showToastWidget(
//     TextNotification(content, textStyle),
//     context: context,
//     isIgnoring: false,
//     duration: const Duration(seconds: 3),
//     animDuration: const Duration(milliseconds: 300),
//     animation: StyledToastAnimation.slideFromTopFade,
//     position: StyledToastPosition.top,
//   );
// }
