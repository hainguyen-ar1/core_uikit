import 'package:com_uikit/chat/models/data/user.dart';
import 'package:com_uikit/chat/state/inherited_chat_theme.dart';
import 'package:com_uikit/chat/util.dart';
import 'package:com_uikit/uikit.dart';
import 'package:flutter/material.dart';

/// Renders user's name as a message heading according to the theme.
class UserName extends StatelessWidget {
  /// Creates user name.
  const UserName({
    super.key,
    required this.author,
  });

  /// Author to show name from.
  final User author;

  @override
  Widget build(BuildContext context) {
    final theme = InheritedChatTheme.of(context).theme;
    final color =
        getUserAvatarNameColor(author.id.hashCode, theme.userAvatarNameColors);
    final name = getUserName(author);

    return name.isEmpty
        ? const SizedBox()
        : Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  author.fullName ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.userNameTextStyle.copyWith(color: color),
                ),
                Text(
                  author.subName ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.userNameTextStyle
                      .copyWith(color: darkGrey, fontWeight: FontWeight.w400),
                )
              ],
            ),
          );
  }
}
