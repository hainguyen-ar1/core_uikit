import 'package:flutter/material.dart';
import 'package:com_uikit/uikit.dart';

class AppDropDown extends StatefulWidget {
  const AppDropDown({
    Key? key,
    required this.items,
    this.prefixIcon,
    this.onChanged,
    this.hintText,
    this.defaultValue,
    // this.isFullWidth = false,
    this.title = '',
    this.backgroundColor,
    this.height,
  }) : super(key: key);
  final Widget? prefixIcon;
  final List<DropDownModel> items;
  final String? hintText;
  final DropDownModel? defaultValue;
  final Function(DropDownModel?)? onChanged;
  // final bool isFullWidth;
  final String title;
  final Color? backgroundColor;
  final double? height;
  @override
  State<AppDropDown> createState() => _AppDropDownState();
}

class _AppDropDownState extends State<AppDropDown> {
  late DropDownModel? selectedValue;
  bool _isOpen = false;
  final GlobalKey<DropdownButton2State> dropdownKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    selectedValue = widget.defaultValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.title.isNotEmpty) ...[
          Align(
            alignment: Alignment.centerLeft,
            child: Text(widget.title,
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w400)),
          ),
          SizedBox(height: 8.w),
        ],
        Padding(
          padding: const EdgeInsets.only(left: 1, right: 1),
          child: DropdownButtonHideUnderline(
            child: DropdownButton2<DropDownModel>(
              key: dropdownKey,
              onMenuStateChange: (isOpen) {
                setState(() {
                  _isOpen = isOpen;
                });
              },
              isExpanded: true,
              customButton: SizedBox(
                height: widget.height ?? 50.h,
                child: CustomButton(
                    cornerRadius: 8.r,
                    onPressed: () {
                      dropdownKey.currentState?.callTap();
                    },
                    isDisable: false,
                    colorBackground:
                        widget.backgroundColor ?? Colors.transparent,
                    colorBorder: ThemeProvider.instance.primaryColor,
                    titleStyle: ThemeProvider.instance.textStyleMed16
                        .copyWith(color: Colors.black),
                    text: selectedValue?.value ?? widget.hintText ?? '',
                    colorIcons: Colors.black,
                    innerAlignment: MainAxisAlignment.spaceBetween,
                    suffixIcon:
                        _isOpen ? Icons.arrow_drop_down : Icons.arrow_right),
              ),
              items: widget.items
                  .map((item) => DropdownMenuItem(
                        value: item,
                        child: Container(
                          height: 50,
                          color: item.key == selectedValue?.key
                              ? const Color(0xffE1E5FF)
                              : Colors.transparent,
                          padding: EdgeInsets.only(
                            left: 15.w,
                            right: 15.w,
                            // top: 15,
                            // bottom: 15,
                          ),
                          child: Row(
                            children: [
                              if (item.prefixIcon != null) ...[
                                item.prefixIcon!,
                                const SizedBox(
                                  width: 5,
                                ),
                              ],
                              Text(
                                item.value,
                                style: ThemeProvider.instance.textStyleMed16
                                    .copyWith(fontWeight: FontWeight.w500),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ))
                  .toList(),
              value: selectedValue,
              onChanged: (item) {
                setState(() {
                  selectedValue = item;
                });
                if (widget.onChanged != null) {
                  widget.onChanged!(item);
                }
              },
              dropdownStyleData: DropdownStyleData(
                padding:
                    const EdgeInsets.only(left: 1, right: 1, top: 1, bottom: 1),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: ThemeProvider.instance.primaryColor,
                  ),
                  color: widget.backgroundColor ?? Colors.transparent,
                ),
                elevation: 0,
                offset: const Offset(0, 0),
                scrollbarTheme: ScrollbarThemeData(
                  radius: Radius.circular(8.r),
                  thickness: MaterialStateProperty.all<double>(6),
                  thumbVisibility: MaterialStateProperty.all<bool>(true),
                ),
              ),
              menuItemStyleData: const MenuItemStyleData(
                padding: EdgeInsets.zero,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class DropDownModel {
  DropDownModel({
    required this.key,
    required this.value,
    this.prefixIcon,
  });
  String key;
  String value;
  Widget? prefixIcon;
  @override
  bool operator ==(Object other) => other is DropDownModel && other.key == key;
}
