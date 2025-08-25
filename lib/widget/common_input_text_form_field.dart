import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:com_uikit/uikit.dart';

class CommonInputTextFormField extends StatefulWidget {
  final Key? inputFieldKey;
  final String? title;
  final String? hint;
  final Widget? widgetLeft;
  final Widget? widgetRight;
  final Widget? bottomWidget;
  final bool enableClear;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final Function(String)? onFieldSubmitted;
  final Function(String?)? onSaved;
  final Function(String)? onChange;
  final VoidCallback? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final InputDecoration? inputDecoration;
  final int? maxLines;
  final bool obscureText;
  final bool readOnly;
  final bool autoFocus;
  final bool enabled;
  final EdgeInsetsGeometry? padding;
  final String? errorMsg;
  final TextInputAction? inputAction;
  final TextStyle? textStyle;
  final double? height;
  final Widget? clearIcon;

  const CommonInputTextFormField(
      {Key? key,
      this.inputFieldKey,
      this.title,
      this.hint,
      this.keyboardType,
      this.controller,
      this.focusNode,
      this.onTap,
      this.onFieldSubmitted,
      this.onSaved,
      this.onChange,
      this.widgetLeft,
      this.widgetRight,
      this.bottomWidget,
      this.enableClear = true,
      this.readOnly = false,
      this.autoFocus = false,
      this.enabled = true,
      this.obscureText = false,
      this.textStyle,
      this.maxLines = 1,
      this.padding,
      this.inputFormatters,
      this.errorMsg,
      this.inputDecoration,
      this.inputAction,
      this.height,
      this.clearIcon})
      : super(key: key);

  @override
  State<CommonInputTextFormField> createState() =>
      _CommonInputTextFormFieldState();
}

class _CommonInputTextFormFieldState extends State<CommonInputTextFormField> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  final bool _hasValue = false;
  bool _hasFocus = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _hasFocus = _focusNode.hasFocus;
      });
    });
  }

  _onChange(String value) {
    widget.onChange?.call(value);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = _hasValue || !widget.enabled
        ? ThemeProvider.instance.textStyleMed14
        : ThemeProvider.instance.textStyleMed14;
    final inputStyle = widget.textStyle ??
        (!widget.enabled
            ? ThemeProvider.instance.textStyleMed14
                .copyWith(fontWeight: FontWeight.normal, color: darkGrey)
            : _hasFocus
                ? ThemeProvider.instance.textStyleMed14
                    .copyWith(fontWeight: FontWeight.normal)
                : ThemeProvider.instance.textStyleMed14
                    .copyWith(fontWeight: FontWeight.normal));

    return InputTextFormField(
      inputFieldKey: widget.inputFieldKey,
      widthInputField: double.infinity,
      heightInputField: widget.height ?? 62.h,
      widthTextField: 251.w,
      heightTextField: 22.h,
      title: widget.title ?? '',
      readOnly: widget.readOnly,
      enabled: widget.enabled,
      autoFocus: widget.autoFocus,
      obscureText: widget.obscureText,
      maxLines: widget.maxLines,
      padding: widget.padding,
      inputFormatters: widget.inputFormatters,
      widgetLeft: widget.widgetLeft,
      widgetRight: _buildWidgetRight(),
      bottomErrorWidget: widget.bottomWidget ?? const SizedBox(),
      keyboardType: widget.keyboardType ?? TextInputType.text,
      titleStyle: titleStyle,
      textInputStyle: inputStyle,
      inputDecoration: widget.inputDecoration ??
          commonInputDecoration(
              prefixIcon: widget.widgetLeft,
              hintText: widget.hint,
              errorMsg: widget.errorMsg),
      borderDecoration: commonBorderDecoration(hasFocus: _hasFocus),
      controller: controller,
      focusNode: widget.focusNode ?? _focusNode,
      onFieldSubmitted: widget.onFieldSubmitted,
      onSaved: widget.onSaved,
      onChange: _onChange,
      onTap: widget.onTap,
      errorMsg: widget.errorMsg,
      inputAction: widget.inputAction,
    );
  }

  TextEditingController get controller => widget.controller ?? _controller;

  Widget? _buildWidgetRight() {
    final List<Widget> widgets = [];
    if (widget.enableClear && _hasValue && _hasFocus) {
      widgets.add(_buildClearWidget());
    }

    if (widget.widgetRight != null) {
      widgets.add(widget.widgetRight!);
    }

    if (widgets.isEmpty) {
      return null;
    }

    return widgets.toRow();
  }

  Widget _buildClearWidget() {
    return GestureDetector(
      onTap: () {
        controller.clear();
        _onChange(controller.text);
      },
      child: widget.clearIcon ??
          Icon(
            Icons.clear_outlined,
            size: 21.r,
          ),
    );
  }
}
