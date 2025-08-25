import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OptionDate {
  final String label;
  final bool isEnable;
  bool isSelected;

  OptionDate({
    required this.label,
    required this.isEnable,
    required this.isSelected,
  });
}

class CustomOptionDateButton extends StatelessWidget {
  final DateTime? initialDate;
  final TextEditingController? textController;
  final double? height;
  final double heightInputField;
  final String title;
  final Function(DateTime)? valueDidChange;
  final Widget errorWidget;
  final BoxDecoration? borderDecoration;
  final InputDecoration? inputDecoration;
  final TextStyle? titleStyle;
  final TextStyle? textInputStyle;
  final Widget? widgetRight;
  final Key? inputFieldKey;
  final double? heightTextField;
  final double? heightOption;
  final double? widthTextField;
  final bool readOnly;
  final bool enabled;
  final DatePickerEntryMode initialEntryMode;
  final List<OptionDate> options;
  final Function(String?)? onSaved;
  final Function(String)? onChange;
  final Function(OptionDate)? onOptionChanged;
  final bool enableDatePicker;
  final Widget? optionSelectedWidget;
  final Widget? optionUnselectedWidget;
  final String formatString;

  const CustomOptionDateButton({
    Key? key,
    required this.textController,
    this.height,
    required this.heightInputField,
    required this.heightOption,
    this.title = "",
    this.valueDidChange,
    this.errorWidget = const SizedBox(),
    this.borderDecoration,
    this.inputDecoration,
    this.titleStyle,
    this.textInputStyle,
    this.widgetRight,
    this.inputFieldKey,
    this.heightTextField,
    this.widthTextField,
    this.initialDate,
    this.readOnly = true,
    this.enabled = true,
    this.initialEntryMode = DatePickerEntryMode.calendar,
    this.onSaved,
    required this.options,
    this.onChange,
    this.onOptionChanged,
    this.enableDatePicker = true,
    this.optionSelectedWidget,
    this.optionUnselectedWidget,
    this.formatString = 'dd/MM/yyyy',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: _buildBoxDecoration(),
          child: SizedBox(
            // width: double.infinity,
            height: heightInputField,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.r)
                  .copyWith(top: 11.h, bottom: 9.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: _buildContent(),
                  ),
                  if (widgetRight != null) _buildWidgetRight(context),
                ],
              ),
            ),
          ),
        ),
        Padding(
            padding: EdgeInsets.only(top: 5.h, left: 16.w), child: errorWidget)
      ],
    );
  }

  List<Widget> _buildContent() {
    final widgets = <Widget>[];
    widgets.add(_buildTitle());

    if (textController?.text.isNotEmpty == true) {
      widgets.add(_buildTextField());
    }

    for (var option in options) {
      widgets.add(_buildCheckboxOption(
        option,
        () => onOptionChanged?.call(option),
      ));
    }

    return widgets;
  }

  Widget _buildWidgetRight(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: GestureDetector(
        onTap: enabled && enableDatePicker ? () => _selectDate(context) : null,
        child: Padding(
          padding: EdgeInsets.only(top: 5.h, bottom: 5.h, left: 5.h),
          child: (widgetRight != null) ? widgetRight! : const SizedBox.shrink(),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Container(
      padding: EdgeInsets.only(bottom: 5.h),
      child: Text(
        title,
        style: titleStyle,
      ),
    );
  }

  Widget _buildTextField() {
    return SizedBox(
      height: heightTextField,
      width: widthTextField,
      child: TextFormField(
        key: inputFieldKey,
        controller: textController,
        readOnly: readOnly,
        enabled: enabled,
        decoration: inputDecoration,
        style: textInputStyle,
        onSaved: onSaved,
        onChanged: onChange,
      ),
    );
  }

  BoxDecoration? _buildBoxDecoration() {
    return borderDecoration;
  }

  _selectDate(BuildContext context) async {
    FocusScope.of(context).requestFocus(FocusNode());
    final DateTime? selected = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2999),
      initialEntryMode: initialEntryMode,
      fieldHintText: formatString.toLowerCase(),
    );
    if (selected != null && selected != initialDate) {
      valueDidChange?.call(selected);
    }
  }

  Widget _buildCheckboxOption(OptionDate option, Function()? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: heightOption,
        width: widthTextField,
        child: Row(
          children: [
            option.isSelected
                ? (optionSelectedWidget ?? Container())
                : (optionUnselectedWidget ?? Container()),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                option.label,
                style: textInputStyle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
