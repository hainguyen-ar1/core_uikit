import 'package:com_uikit/chat/services/util.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meta/meta.dart';
import 'package:collection/collection.dart';

import 'message.dart';
import 'user.dart';

part 'room.g.dart';

/// All possible room types.
enum RoomType { channel, direct, group }

/// A class that represents a room where 2 or more participants can chat.
@JsonSerializable()
@immutable
abstract class Room extends Equatable {
  /// Creates a [Room].
  const Room._(
      {this.createdAt,
      required this.id,
      this.imageUrl,
      this.lastMessages,
      this.metadata,
      this.name,
      this.readedUsers,
      required this.type,
      this.updatedAt,
      this.recentMessage,
      this.recentMessageSender,
      required this.users,
      this.isActive});

  const factory Room({
    int? createdAt,
    required String id,
    String? imageUrl,
    List<Message>? lastMessages,
    Map<String, dynamic>? metadata,
    String? name,
    required RoomType? type,
    int? updatedAt,
    String? recentMessage,
    String? recentMessageSender,
    List<String>? readedUsers,
    required List<User> users,
    bool? isActive,
  }) = _Room;

  /// Creates room from a map (decoded JSON).
  factory Room.fromJson(Map<String, dynamic> json) => _$RoomFromJson(json);

  /// Created room timestamp, in ms.
  final int? createdAt;

  /// Room's unique ID.
  final String id;

  /// Room's image. In case of the [RoomType.direct] - avatar of the second person,
  /// otherwise a custom image [RoomType.group].
  final String? imageUrl;

  /// List of last messages this room has received.
  final List<Message>? lastMessages;

  final List<String>? readedUsers;

  /// Additional custom metadata or attributes related to the room.
  final Map<String, dynamic>? metadata;

  /// Room's name. In case of the [RoomType.direct] - name of the second person,
  /// otherwise a custom name [RoomType.group].
  final String? name;

  /// [RoomType].
  final RoomType? type;

  /// Updated room timestamp, in ms.
  final int? updatedAt;

  /// List of users which are in the room.
  final List<User> users;

  /// Updated room timestamp, in ms.
  final String? recentMessage;

  /// Updated room timestamp, in ms.
  final String? recentMessageSender;

  final bool? isActive;

  String? roomName({String? currentUserId}) {
    if (type == RoomType.direct) {
      return users
          .firstWhereOrNull((element) => element.id != currentUserId)
          ?.fullName;
    }
    return name;
  }

  /// Equatable props.
  @override
  List<Object?> get props => [
        createdAt,
        id,
        imageUrl,
        lastMessages,
        metadata,
        name,
        readedUsers,
        type,
        updatedAt,
        recentMessage,
        recentMessageSender,
        users,
        isActive
      ];

  /// Creates a copy of the room with an updated data.
  /// [imageUrl], [name] and [updatedAt] with null values will nullify existing values
  /// [metadata] with null value will nullify existing metadata, otherwise
  /// both metadatas will be merged into one Map, where keys from a passed
  /// metadata will overwite keys from the previous one.
  /// [type] and [users] with null values will be overwritten by previous values.
  Room copyWith(
      {int? createdAt,
      String? id,
      String? imageUrl,
      List<Message>? lastMessages,
      Map<String, dynamic>? metadata,
      List<String>? readedUsers,
      String? name,
      RoomType? type,
      int? updatedAt,
      String recentMessage,
      String recentMessageSender,
      List<User>? users,
      bool? isActive});

  /// Converts room to the map representation, encodable to JSON.
  Map<String, dynamic> toJson() => _$RoomToJson(this);
}

/// A utility class to enable better copyWith.
class _Room extends Room {
  const _Room(
      {super.createdAt,
      required super.id,
      super.imageUrl,
      super.lastMessages,
      super.metadata,
      super.name,
      super.readedUsers,
      super.recentMessage,
      super.recentMessageSender,
      required super.type,
      super.updatedAt,
      required super.users,
      super.isActive})
      : super._();

  @override
  Room copyWith({
    dynamic createdAt = _Unset,
    String? id,
    dynamic imageUrl = _Unset,
    dynamic lastMessages = _Unset,
    dynamic metadata = _Unset,
    dynamic readedUsers = _Unset,
    dynamic name = _Unset,
    dynamic recentMessage = _Unset,
    dynamic recentMessageSender = _Unset,
    dynamic type = _Unset,
    dynamic updatedAt = _Unset,
    dynamic isActive = _Unset,
    List<User>? users,
  }) =>
      _Room(
        createdAt: createdAt == _Unset ? this.createdAt : createdAt as int?,
        id: id ?? this.id,
        imageUrl: imageUrl == _Unset ? this.imageUrl : imageUrl as String?,
        lastMessages: lastMessages == _Unset
            ? this.lastMessages
            : lastMessages as List<Message>?,
        metadata: metadata == _Unset
            ? this.metadata
            : metadata as Map<String, dynamic>?,
        name: name == _Unset ? this.name : name as String?,
        readedUsers: readedUsers == _Unset
            ? this.readedUsers
            : readedUsers as List<String>?,
        recentMessage: recentMessage == _Unset
            ? this.recentMessage
            : recentMessage as String?,
        recentMessageSender: recentMessage == _Unset
            ? this.recentMessageSender
            : recentMessageSender as String?,
        type: type == _Unset ? this.type : type as RoomType?,
        updatedAt: updatedAt == _Unset ? this.updatedAt : updatedAt as int?,
        isActive: isActive == _Unset ? this.isActive : isActive as bool?,
        users: users ?? List.from(this.users)
          ..sort((u1, u2) {
            final result = (u1.role?.toShortString() ?? '')
                .compareTo((u2.role?.toShortString() ?? ''));
            if (result == 0) {
              return (u1.fullName?.split(' ').last ?? '')
                  .compareTo((u2.fullName?.split(' ').last ?? ''));
            }

            return result;
          }),
      );
}

class _Unset {}
