import 'package:com_uikit/comment_box/triangle_buble.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';

class InBubble extends StatelessWidget {
  final String message;
  final Color color;
  final TextStyle? style;
  const InBubble(
      {Key? key, required this.message, this.color = Colors.grey, this.style})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Transform(
          alignment: Alignment.center,
          transform: Matrix4.rotationY(math.pi),
          child: CustomPaint(
            painter: Triangle(color),
          ),
        ),
        Flexible(
          child: Container(
            padding: EdgeInsets.all(15.w),
            margin: EdgeInsets.only(bottom: 5.h),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(19.r),
                bottomLeft: Radius.circular(19.r),
                bottomRight: Radius.circular(19.r),
              ),
            ),
            child: Text(
              message,
              style: style,
            ),
          ),
        ),
      ],
    );
  }
}
