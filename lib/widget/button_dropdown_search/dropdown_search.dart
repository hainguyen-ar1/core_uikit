import 'package:com_uikit/widget/button_dropdown_search/object_dropdown.dart';
import 'package:com_uikit/widget/input_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum DropdownListState { initial, loading, success, error }

class DropdownSearchButton extends StatefulWidget {
  final DropdownListState state;
  final TextEditingController? textController;
  final List<ObjectDropDown> items;
  final double? height;
  final double heightInputField;
  final String title;
  final ObjectDropDown? selectedValue;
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
  final Key? inputFieldKey;
  final double? heightTextField;
  final double? widthTextField;
  final bool readOnly;
  final bool enableSearch;
  final FocusNode? focusNode;
  final Function(String)? onChange;
  final Function(ObjectDropDown?)? onSaved;

  const DropdownSearchButton(
      {Key? key,
      this.state = DropdownListState.initial,
      required this.textController,
      required this.items,
      this.height,
      required this.heightInputField,
      this.title = "",
      this.selectedValue,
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
      this.heightTextField,
      this.widthTextField,
      this.enableSearch = true,
      this.focusNode,
      this.readOnly = false,
      this.onChange,
      this.onSelectNothing,
      this.onSaved})
      : super(key: key);

  @override
  _DropdownSearchButtonState createState() => _DropdownSearchButtonState();
}

class _DropdownSearchButtonState extends State<DropdownSearchButton> {
  late FocusNode _focusNode;
  final _laylink = LayerLink();
  OverlayEntry? _entry;

  final _buildOverlayNotifier = ValueNotifier(0);
  bool _isShowOverlay = false;
  bool _isAlreadySelectedValue = false;
  bool _initial = true;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_initial) {
        return;
      }
      _initial = false;
      widget.textController?.text = widget.selectedValue?.getName() ?? '';
      _focusNode.addListener(() {
        if (_focusNode.hasFocus) {
          _showOverlay();
          _isShowOverlay = true;
        } else {
          if (_isShowOverlay) {
            _hideOverlay();
            if (widget.selectedValue == null &&
                widget.onSelectNothing != null &&
                !_isAlreadySelectedValue) {
              widget.onSelectNothing!();
            }
            _isShowOverlay = false;
          }
        }
      });
    });
  }

  void _showOverlay() {
    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    _entry = OverlayEntry(builder: (context) {
      return FutureBuilder(
          future: Future.delayed(const Duration(microseconds: 200)),
          builder: (c, s) => s.connectionState == ConnectionState.done
              ? Positioned(
                  width: size.width,
                  child: CompositedTransformFollower(
                      link: _laylink,
                      showWhenUnlinked: false,
                      offset: Offset(0, size.height + 5.h),
                      child: ValueListenableBuilder(
                          valueListenable: _buildOverlayNotifier,
                          builder: (context, value, child) {
                            return widget.items.isNotEmpty
                                ? _buidOverlay()
                                : Container();
                          })))
              : const SizedBox());
    });
    overlay.insert(_entry!);
  }

  void _hideOverlay() {
    _entry?.remove();
    _entry = null;
  }

  Widget _buidOverlay() => Material(
        color: Colors.transparent,
        child: AnimatedContainer(
          decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 1.r,
                  color: const Color(0xFFF1F1FA),
                )
              ],
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: const Color(0xFFF1F1FA)),
              color: const Color(0xFFFFFFFF)),
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          child: _buildOptionList(),
        ),
      );

  Widget _buildOptionList() {
    switch (widget.state) {
      case DropdownListState.initial:
      case DropdownListState.success:
        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: widget.height ?? 150.h),
          child: ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.only(top: 10.h, left: 16.w),
            itemCount: widget.items.length,
            itemBuilder: (context, index) {
              return InkWell(
                key: Key(widget.items[index].getId().toString()),
                onTap: () {
                  widget.textController!.text = widget.items[index].getName();
                  _hideOverlay();
                  _focusNode.unfocus();
                  widget.valueDidChange!.call(widget.items[index]);
                  _isAlreadySelectedValue = true;
                  if (_focusNode.hasFocus) {
                    FocusScope.of(context).unfocus();
                  }
                },
                child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: Text(widget.items[index].getName(),
                        style: (widget.items[index].getName() !=
                                widget.textController!.text)
                            ? widget.itemTextStyle
                            : widget.selectedItemTextStyle)),
              );
            },
          ),
        );
      case DropdownListState.loading:
        return const Center(
          child: CircularProgressIndicator(),
        );
      case DropdownListState.error:
        return const Center(
          child: Text("Error"),
        );
    }
  }

  void toggleFocus() {
    if (_focusNode.hasFocus) {
      if (!widget.enableSearch) {
        _focusNode.unfocus();
      }
      return;
    }
    FocusScope.of(context).requestFocus(_focusNode);
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _buildOverlayNotifier.value++;
    });
    return GestureDetector(
      onTap: widget.readOnly ? null : toggleFocus,
      child: CompositedTransformTarget(
        link: _laylink,
        child: InputTextFormField(
          onTap: widget.readOnly ? null : toggleFocus,
          readOnly: widget.readOnly || !widget.enableSearch,
          inputFieldKey: widget.inputFieldKey,
          bottomErrorWidget: widget.errorWidget,
          controller: widget.textController,
          heightInputField: widget.heightInputField,
          heightTextField: widget.heightTextField ?? 21.h,
          widthTextField: widget.widthTextField ?? 251.w,
          title: widget.title,
          titleStyle: widget.titleStyle,
          textInputStyle: widget.inputStyle,
          widthInputField: double.infinity,
          widgetRight: widget.widgetRight,
          widgetLeft: widget.widgetLeft,
          inputDecoration: widget.inputDecoration,
          borderDecoration: widget.boxDecoration,
          focusNode: _focusNode,
          enabled: !widget.readOnly,
          onChange: widget.onChange,
          onSaved: (value) {
            if (widget.onSaved != null) {
              widget.onSaved!(widget.selectedValue);
            }
          },
        ),
      ),
    );
  }
}
