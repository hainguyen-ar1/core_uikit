import 'package:com_uikit/widget/button_dropdown_search/simple_form_field.dart';
import 'package:com_uikit/widget/button_dropdown_search/object_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:diacritic/diacritic.dart';

class PopupDropdownSearchButton extends StatefulWidget {
  final TextEditingController? textController;
  final List<ObjectDropDown> itemList;
  final double? height;
  final double heightInputField;
  final String title;
  final ObjectDropDown? itemSelected;
  final Function(ObjectDropDown)? valueDidChange;
  final VoidCallback? onSelectNothing;
  final Widget errorWidget;
  final BoxDecoration? boxDecoration;
  final InputDecoration? inputDecoration;
  final TextStyle? titleStyle;
  final TextStyle? inputStyle;
  final TextStyle? itemTextStyle;
  final TextStyle? selectedItemTextStyle;
  final Widget? widgetRight;
  final Widget? widgetLeft;
  final Widget? widgetPopupRight;
  final Widget? widgetPopupLeft;
  final Key? inputFieldKey;
  final Key? actionKey;
  final double? heightTextField;
  final double? widthTextField;
  final double? widthInputField;
  final bool readOnly;
  final bool enableSearch;
  final FocusNode? focusNode;
  final Function(String)? onChange;
  final Function(ObjectDropDown?)? onSaved;
  final String? hintText;
  final TextStyle? inputEmptyStyle;
  final Color? lineColor;
  final TextStyle? listEmptyStyle;

  const PopupDropdownSearchButton(
      {Key? key,
      required this.textController,
      required this.itemList,
      this.height,
      required this.heightInputField,
      this.title = "",
      this.itemSelected,
      this.valueDidChange,
      this.errorWidget = const SizedBox(),
      this.boxDecoration,
      this.inputDecoration,
      this.titleStyle,
      this.inputStyle,
      this.itemTextStyle,
      this.selectedItemTextStyle,
      this.widgetRight,
      this.widgetLeft,
      this.inputFieldKey,
      this.actionKey,
      this.heightTextField,
      this.widthTextField,
      this.widthInputField,
      this.widgetPopupRight,
      this.widgetPopupLeft,
      this.enableSearch = true,
      this.focusNode,
      this.readOnly = false,
      this.onChange,
      this.onSelectNothing,
      this.inputEmptyStyle,
      this.hintText,
      this.lineColor,
      this.listEmptyStyle,
      this.onSaved})
      : super(key: key);

  @override
  PopupDropdownSearchButtonState createState() =>
      PopupDropdownSearchButtonState();
}

class PopupDropdownSearchButtonState extends State<PopupDropdownSearchButton> {
  final _buildOverlayNotifier = ValueNotifier(0);
  List<ObjectDropDown> _itemList = [];
  List<ObjectDropDown> _displayList = [];
  ObjectDropDown? _selectedValue;
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _itemList = widget.itemList;
    _displayList = widget.itemList;
    _selectedValue = widget.itemSelected;
    widget.textController?.text = _selectedValue?.getName() ?? '';
  }

  void updateSelectedValue(ObjectDropDown? value, [bool? rebuild]) {
    _selectedValue = value;
    widget.textController?.text = _selectedValue?.getName() ?? '';
    if (rebuild == true) {
      setState(() {});
    }
  }

  void updateList(List<ObjectDropDown> list, [bool? rebuild]) {
    _displayList = list;
    _itemList = list;
    if (rebuild == true) {
      setState(() {});
    }
  }

  get currentValue => _selectedValue;

  Widget _buildOptionList(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.r),
                  topRight: Radius.circular(10.r))),
          child: StatefulBuilder(
            builder: (context, setState) => Column(
              children: [
                SimpleFormField(
                  lineColor: widget.lineColor,
                  onTapRight: () {
                    widget.onSelectNothing?.call();
                    _textController.clear();
                    _displayList = _itemList;
                    Navigator.pop(context);
                  },
                  readOnly: widget.readOnly || !widget.enableSearch,
                  widgetLeft: !widget.enableSearch == false
                      ? widget.widgetPopupLeft
                      : null,
                  widgetRight: widget.widgetPopupRight,
                  widthInputField: double.infinity,
                  heightInputField: 44.h,
                  widthTextField: widget.widthTextField,
                  heightTextField: widget.heightTextField,
                  autoFocus: true,
                  controller: _textController,
                  onChanged: (value) {
                    if (_textController.text.isNotEmpty == true) {
                      _displayList = _itemList
                          .where((element) => removeDiacritics(
                                  element.getName())
                              .toLowerCase()
                              .contains(removeDiacritics(
                                  _textController.text.toLowerCase().trim())))
                          .toList();
                    } else {
                      _displayList = _itemList;
                    }
                    _selectedValue = null;
                    setState(() {});
                  },
                ),
                Expanded(
                  child: Stack(
                    children: [
                      ListView.builder(
                        padding: EdgeInsets.only(left: 16.w),
                        itemCount: _displayList.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            key: Key(_displayList[index].getName()),
                            onTap: () {
                              Navigator.pop(context);
                              widget.textController!.text =
                                  _displayList[index].getName();
                              _selectedValue = _displayList[index];
                              widget.valueDidChange!.call(_displayList[index]);
                            },
                            child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 8.h),
                                child: Text(_displayList[index].getName(),
                                    style: (_displayList[index].getName() ==
                                            widget.textController!.text)
                                        ? widget.itemTextStyle
                                        : widget.selectedItemTextStyle)),
                          );
                        },
                      ),
                      Visibility(
                          visible: _displayList.isEmpty,
                          child: Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: 18.w, vertical: 16.h),
                              child: Text(
                                'Không tìm thấy kết quả nào phù hợp Vui lòng thử lại.',
                                textAlign: TextAlign.center,
                                style: widget.listEmptyStyle,
                              ))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _showPopup() {
    FocusScope.of(context).unfocus();
    showGeneralDialog(
        context: context,
        barrierDismissible: true,
        barrierLabel:
            MaterialLocalizations.of(context).modalBarrierDismissLabel,
        barrierColor: Colors.black45,
        transitionDuration: const Duration(milliseconds: 200),
        pageBuilder: (BuildContext buildContext, Animation animation,
            Animation secondaryAnimation) {
          return _buildOptionList(buildContext);
        });
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _buildOverlayNotifier.value++;
    });
    return GestureDetector(
        onTap: widget.readOnly ? null : _showPopup,
        key: widget.actionKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              width: 0,
              height: 0,
              child: TextFormField(
                key: widget.inputFieldKey,
                controller: _textController,
                onSaved: (value) {
                  widget.onSaved?.call(_selectedValue);
                },
              ),
            ),
            Container(
              decoration: _buildBoxDecoration(),
              child: SizedBox(
                width: widget.widthInputField ?? 350.w,
                height: widget.heightInputField,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.r)
                      .copyWith(top: 11.h, bottom: 9.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildWidgetLeft(),
                      SizedBox(
                        width: (widget.widgetLeft != null) ? 16.h : 0,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildTitle(),
                            SizedBox(height: 4.h),
                            _buildText(),
                          ],
                        ),
                      ),
                      if (widget.widgetRight != null) _buildWidgetRight(),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
                padding: EdgeInsets.only(top: 5.h, left: 16.w),
                child: widget.errorWidget)
          ],
        ));
  }

  Widget _buildText() {
    return SizedBox(
      width: widget.widthTextField,
      child: Text(
          widget.textController?.text.isEmpty == true
              ? widget.hintText ?? ''
              : widget.textController?.text ?? '',
          overflow: TextOverflow.ellipsis,
          style: widget.textController?.text.isEmpty == true
              ? widget.inputEmptyStyle
              : widget.inputStyle),
    );
  }

  BoxDecoration? _buildBoxDecoration() {
    return widget.boxDecoration;
  }

  Widget _buildWidgetRight() {
    return (widget.widgetRight != null)
        ? widget.widgetRight!
        : const SizedBox.shrink();
  }

  Text _buildTitle() {
    return Text(
      widget.title,
      style: widget.titleStyle,
    );
  }

  Widget _buildWidgetLeft() {
    return (widget.widgetLeft != null)
        ? widget.widgetLeft!
        : const SizedBox.shrink();
  }
}
