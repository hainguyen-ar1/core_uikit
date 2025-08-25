import 'package:com_uikit/theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// A class that represents attachment button widget.
class CaptureButton extends StatelessWidget {
  /// Creates attachment button widget.
  const CaptureButton({
    super.key,
    this.isLoading = false,
    this.onPressed,
    this.padding = EdgeInsets.zero,
  });

  /// Show a loading indicator instead of the button.
  final bool isLoading;

  /// Callback for attachment button tap event.
  final VoidCallback? onPressed;

  /// Padding around the button.
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsetsDirectional.fromSTEB(
          0,
          0,
          0,
          10,
        ),
        child: IconButton(
          constraints: const BoxConstraints(
            minHeight: 24,
            minWidth: 24,
          ),
          icon: isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    backgroundColor: Colors.transparent,
                    strokeWidth: 1.5,
                    // valueColor: AlwaysStoppedAnimation<Color>(
                    //   InheritedChatTheme.of(context).theme.inputTextColor,
                    // ),
                  ),
                )
              : Icon(
                  CupertinoIcons.photo_camera,
                  color: ThemeProvider.instance.primaryColor,
                ),
          onPressed: isLoading ? null : onPressed,
          padding: padding,
          splashRadius: 24,
          // tooltip:
          //     InheritedL10n.of(context).l10n.attachmentButtonAccessibilityLabel,
        ),
      );
}
