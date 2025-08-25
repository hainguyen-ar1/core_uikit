import 'package:com_uikit/chat/state/inherited_chat_theme.dart';
import 'package:com_uikit/chat/state/inherited_user.dart';
import 'package:com_uikit/chat/util.dart';
import 'package:flutter/material.dart';
import 'package:com_uikit/chat/models/data/messages/file_message.dart'
    as file_message;

/// A class that represents file message widget.
class FileMessage extends StatelessWidget {
  /// Creates a file message widget based on a [FileMessage].
  const FileMessage({
    super.key,
    required this.message,
  });

  /// [FileMessage].
  final file_message.FileMessage message;

  @override
  Widget build(BuildContext context) {
    final user = InheritedUser.of(context).user;
    final color =
        user.id == message.author.id ? const Color(0xffffffff) : const Color(0xff6f61e8);

    return Semantics(
      label: 'File',
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(
          16,
          16,
          20,
          16,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(21),
              ),
              height: 42,
              width: 42,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (message.isLoading ?? false)
                    Positioned.fill(
                      child: CircularProgressIndicator(
                        color: color,
                        strokeWidth: 2,
                      ),
                    ),
                  InheritedChatTheme.of(context).theme.documentIcon != null
                      ? InheritedChatTheme.of(context).theme.documentIcon!
                      : Image.asset(
                          'assets/icon-document.png',
                          color: color,
                          package: 'flutter_chat_ui',
                        ),
                ],
              ),
            ),
            Flexible(
              child: Container(
                margin: const EdgeInsetsDirectional.only(
                  start: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      message.name,
                      style: user.id == message.author.id
                          ? InheritedChatTheme.of(context)
                              .theme
                              .sentMessageBodyTextStyle
                          : InheritedChatTheme.of(context)
                              .theme
                              .receivedMessageBodyTextStyle,
                      textWidthBasis: TextWidthBasis.longestLine,
                    ),
                    Container(
                      margin: const EdgeInsets.only(
                        top: 4,
                      ),
                      child: Text(
                        formatBytes(message.size.truncate()),
                        style: user.id == message.author.id
                            ? InheritedChatTheme.of(context)
                                .theme
                                .sentMessageCaptionTextStyle
                            : InheritedChatTheme.of(context)
                                .theme
                                .receivedMessageCaptionTextStyle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
