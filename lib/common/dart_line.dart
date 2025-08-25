import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashLine extends StatelessWidget {
  final Color color;
  final Axis axis;
  const DashLine(
      {Key? key,
      this.color = const Color(0X338C8C87),
      this.axis = Axis.horizontal})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return axis == Axis.horizontal
        ? Row(
            children: List.generate(40, (index) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: 2.w, right: 2.w),
                  child: Container(
                    height: 1.h,
                    width: 4.w,
                    color: color,
                  ),
                ),
              );
            }),
          )
        : Column(
            children: List.generate(40, (index) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: 2.w, bottom: 2.w),
                  child: Container(
                    height: 4.h,
                    width: 4.w,
                    color: color,
                  ),
                ),
              );
            }),
          );
  }
}
