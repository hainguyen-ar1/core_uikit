import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SimpleFormField extends StatelessWidget {
  final Key? inputFieldKey;
  final Widget? widgetLeft;
  final Widget? widgetRight;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final double? widthInputField;
  final double? heightInputField;
  final double? widthTextField;
  final double? heightTextField;
  final bool readOnly;
  final bool autoFocus;
  final VoidCallback? onTapRight;
  final Color? lineColor;
  final Key? actionKey;

  const SimpleFormField({
    Key? key,
    this.inputFieldKey,
    required this.widthInputField,
    required this.heightInputField,
    this.widthTextField,
    this.heightTextField,
    this.controller,
    this.onChanged,
    this.widgetLeft,
    this.widgetRight,
    this.readOnly = false,
    this.autoFocus = false,
    this.onTapRight,
    this.lineColor,
    this.actionKey,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: widthInputField ?? 251.w,
          height: heightInputField ?? 22.h,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w)
                .copyWith(top: 11.h, bottom: 9.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildWidgetLeft(),
                    SizedBox(
                      width: (widgetLeft != null) ? 16.h : 0,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildTextField(),
                      ],
                    ),
                  ],
                ),
                if (widgetRight != null) _buildWidgetRight(),
              ],
            ),
          ),
        ),
        Container(
          height: 1.h,
          color: lineColor ?? Colors.transparent,
          margin: EdgeInsets.symmetric(horizontal: 16.w),
        ),
        Padding(padding: EdgeInsets.only(top: 5.h, left: 16.w))
      ],
    );
  }

  Widget _buildWidgetRight() {
    return GestureDetector(
        onTap: onTapRight,
        child: (widgetRight != null) ? widgetRight! : const SizedBox.shrink());
  }

  Widget _buildTextField() {
    return SizedBox(
      height: heightTextField,
      width: widthTextField,
      child: TextFormField(
        decoration: InputDecoration(
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 1.w),
            isDense: true),
        key: inputFieldKey,
        controller: controller,
        readOnly: readOnly,
        onChanged: onChanged,
        autofocus: autoFocus,
      ),
    );
  }

  Widget _buildWidgetLeft() {
    return (widgetLeft != null) ? widgetLeft! : const SizedBox.shrink();
  }
}
