import 'package:com_uikit/utils/color_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

showCommonDialog(BuildContext context, Key? key,
    Widget Function(BuildContext dialogContext) child) {
  return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (dialogContext) => WillPopScope(
            onWillPop: () async => false,
            child: Dialog(
              insetPadding:
                  EdgeInsets.symmetric(horizontal: 20.0.w, vertical: 24.0.h),
              key: key,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16.r))),
              child: child(dialogContext),
            ),
          ));
}

showCupertinoDatePickerDialog({
  required BuildContext context,
  Function(DateTime)? onDateTimeChanged,
  Function(DateTime)? onCompled,
  DateTime? initialDateTime,
  DateTime? minimumDate,
  DateTime? maximumDate,
  CupertinoDatePickerMode mode = CupertinoDatePickerMode.date,
}) {
  DateTime newValue = initialDateTime ?? DateTime.now();
  return showCupertinoModalPopup<void>(
    context: context,
    builder: (BuildContext context) => Container(
      color: CupertinoColors.systemBackground.resolveFrom(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel')),
              TextButton(
                  onPressed: () {
                    onCompled?.call(newValue);
                    Navigator.of(context).pop();
                  },
                  child: const Text('Done')),
            ],
          ),
          Divider(
            color: darkGrey,
          ),
          Container(
            height: 256,
            // padding: const EdgeInsets.only(top: 6.0),
            // The Bottom margin is provided to align the popup above the system
            // navigation bar.
            margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            // Provide a background color for the popup.
            // color: CupertinoColors.systemBackground.resolveFrom(context),
            // Use a SafeArea widget to avoid system overlaps.
            child: SafeArea(
              top: false,
              child: CupertinoDatePicker(
                  initialDateTime: initialDateTime,
                  minimumDate: minimumDate,
                  maximumDate: maximumDate,
                  mode: mode,
                  use24hFormat: true,
                  // This is called when the user changes the dateTime.
                  onDateTimeChanged: (value) {
                    newValue = value;
                    onDateTimeChanged?.call(value);
                  }),
            ),
          ),
        ],
      ),
    ),
  );
}
