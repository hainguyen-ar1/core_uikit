import 'dart:io';

import 'package:com_uikit/uikit.dart';
import 'package:com_uikit/utils/color_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class WidgetAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Color? backgroundColor;
  final Color? textColor;
  final Color? iconColor;
  final String? icon;
  final String? title;
  final Widget? centerWidget;
  final double? height;
  final bool hideBack;
  final bool? centerTitle;
  final VoidCallback? onClickIconLeft;
  final VoidCallback? onClickIconRight;
  final Widget? widgetRight;
  final TextStyle? titleStyle;
  final double? elevation;
  final EdgeInsets? paddingIconLeft;

  const WidgetAppBar(
      {super.key,
      this.backgroundColor,
      this.textColor = Colors.black,
      this.icon,
      this.title = '',
      this.height = kToolbarHeight,
      this.hideBack = false,
      this.onClickIconLeft,
      this.iconColor = Colors.black,
      this.onClickIconRight,
      this.widgetRight,
      this.centerWidget,
      this.centerTitle,
      this.titleStyle = const TextStyle(color: Colors.black),
      this.elevation,
      this.paddingIconLeft});

  @override
  Size get preferredSize => Size.fromHeight(height!);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: elevation ?? 2,
      shadowColor: shadowGrey,
      // actions: menuItem,
      systemOverlayStyle: Platform.isIOS ? SystemUiOverlayStyle.dark : null,
      toolbarHeight: preferredSize.height,
      iconTheme: IconThemeData(
        color: textColor,
      ),
      automaticallyImplyLeading: !hideBack,
      actions: [
        (widgetRight != null)
            ? GestureDetector(
                onTap: onClickIconRight,
                child: widgetRight,
              )
            : const SizedBox()
      ],
      leading: hideBack
          ? null
          : GestureDetector(
              key: const Key('btnBack'),
              onTap: onClickIconLeft,
              child: (icon != null)
                  ? AbsorbPointer(
                      child: Container(
                        padding: paddingIconLeft ??
                            const EdgeInsets.fromLTRB(
                                kToolbarHeight / 2,
                                kToolbarHeight / 4,
                                kToolbarHeight / 4,
                                kToolbarHeight / 4),
                        child: SvgPicture.asset(
                          icon!,
                        ),
                      ),
                    )
                  : AbsorbPointer(
                      child: Icon(
                        Icons.keyboard_arrow_left,
                        color: iconColor,
                        size: 34,
                      ),
                    )),
      title: centerWidget ??
          Text(
            title ?? '',
            style: titleStyle,
          ),
      backgroundColor: backgroundColor ?? white,
      centerTitle: centerTitle ?? true,
    );
  }
}
