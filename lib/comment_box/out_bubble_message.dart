import 'package:com_uikit/comment_box/triangle_buble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OutBubble extends StatelessWidget {
  final String message;
  final Color color;
  final TextStyle? style;
  const OutBubble(
      {Key? key, required this.message, this.color = Colors.indigo, this.style})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
            margin: EdgeInsets.only(bottom: 5.h),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(19.r),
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
        CustomPaint(painter: Triangle(color)),
      ],
    );
  }
}
