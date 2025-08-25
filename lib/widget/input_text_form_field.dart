import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:com_uikit/uikit.dart';

class InputTextFormField extends StatelessWidget {
  final Key? inputFieldKey;
  final String title;
  final Widget? widgetLeft;
  final Widget? widgetRight;
  final Widget? bottomErrorWidget;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final Function(String)? onFieldSubmitted;
  final Function(String?)? onSaved;
  final Function(String)? onChange;
  final VoidCallback? onTap;
  final BoxDecoration? borderDecoration;
  final InputDecoration? inputDecoration;
  final TextStyle? titleStyle;
  final TextStyle? textInputStyle;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;
  final double? widthInputField;
  final double? heightInputField;
  final double? widthTextField;
  final double? heightTextField;
  final bool obscureText;
  final bool readOnly;
  final bool autoFocus;
  final bool enabled;
  final EdgeInsetsGeometry? padding;
  final String? errorMsg;
  final TextInputAction? inputAction;

  const InputTextFormField(
      {Key? key,
      this.inputFieldKey,
      required this.title,
      required this.widthInputField,
      required this.heightInputField,
      this.widthTextField,
      this.heightTextField,
      this.keyboardType,
      this.controller,
      this.focusNode,
      this.onTap,
      this.onFieldSubmitted,
      this.onSaved,
      this.onChange,
      this.widgetLeft,
      this.widgetRight,
      this.readOnly = false,
      this.autoFocus = false,
      this.enabled = true,
      this.obscureText = false,
      this.borderDecoration,
      this.inputDecoration,
      this.titleStyle,
      this.textInputStyle,
      this.maxLines = 1,
      this.padding,
      this.inputFormatters,
      this.errorMsg,
      this.bottomErrorWidget,
      this.inputAction})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      IgnorePointer(
        ignoring: readOnly,
        child: TextFormField(
            key: inputFieldKey,
            controller: controller,
            readOnly: readOnly,
            autofocus: autoFocus,
            enabled: enabled,
            obscureText: obscureText,
            obscuringCharacter: "*",
            maxLines: maxLines,
            decoration: inputDecoration,
            style: textInputStyle,
            keyboardType: keyboardType,
            onFieldSubmitted: onFieldSubmitted,
            onSaved: onSaved,
            onTap: onTap,
            focusNode: focusNode,
            onChanged: onChange,
            textInputAction: inputAction,
            inputFormatters: inputFormatters),
      ),
      if (errorMsg != null)
        Container(
          alignment: AlignmentDirectional.centerStart,
          padding: EdgeInsets.only(left: 10.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                errorMsg ?? '',
                style: ThemeProvider.instance.textStyleMed12
                    .copyWith(color: Colors.red, fontWeight: FontWeight.normal),
              ).padding(top: 10),
              if (bottomErrorWidget != null) bottomErrorWidget!,
            ],
          ),
        ),
    ].toColumn();
  }
}
