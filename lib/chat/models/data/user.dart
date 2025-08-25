import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meta/meta.dart';

part 'user.g.dart';

/// All possible roles user can have.
enum Role { admin, agent, moderator, user }

/// A class that represents user.
@JsonSerializable()
@immutable
abstract class User extends Equatable {
  /// Creates a user.
  const User._(
      {this.createdAt,
      this.fullName,
      required this.id,
      this.imageUrl,
      this.title,
      this.lastSeen,
      this.isOnline,
      this.metadata,
      this.role,
      this.updatedAt,
      this.subName});

  const factory User(
      {int? createdAt,
      String? fullName,
      required String id,
      String? imageUrl,
      String? title,
      bool? isOnline,
      int? lastSeen,
      Map<String, dynamic>? metadata,
      Role? role,
      int? updatedAt,
      String? subName}) = _User;

  /// Creates user from a map (decoded JSON).
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// Created user timestamp, in ms.
  final int? createdAt;

  /// First name of the user.
  final String? fullName;

  /// Unique ID of the user.
  final String id;

  final bool? isOnline;

  /// Remote image URL representing user's avatar.
  final String? imageUrl;

  /// Last name of the user.
  final String? title;

  /// Timestamp when user was last visible, in ms.
  final int? lastSeen;

  /// Additional custom metadata or attributes related to the user.
  final Map<String, dynamic>? metadata;

  /// User [Role].
  final Role? role;

  /// Updated user timestamp, in ms.
  final int? updatedAt;

  /// Last name of the user.
  final String? subName;

  /// Equatable props.
  @override
  List<Object?> get props => [
        createdAt,
        fullName,
        id,
        imageUrl,
        title,
        lastSeen,
        isOnline,
        metadata,
        role,
        updatedAt,
        subName
      ];

  User copyWith(
      {int? createdAt,
      String? fullName,
      String? id,
      String? imageUrl,
      String? title,
      int? lastSeen,
      bool? isOnline,
      Map<String, dynamic>? metadata,
      Role? role,
      int? updatedAt,
      String subName});

  /// Converts user to the map representation, encodable to JSON.
  Map<String, dynamic> toJson() => _$UserToJson(this);

  @override
  String toString() {
    return 'User(createdAt: $createdAt, fullName: $fullName, id: $id, imageUrl: $imageUrl, title: $title, lastSeen: $lastSeen, metadata: $metadata, role: $role, updatedAt: $updatedAt, subName: $subName)';
  }
}

/// A utility class to enable better copyWith.
class _User extends User {
  const _User(
      {super.createdAt,
      super.fullName,
      required super.id,
      super.imageUrl,
      super.title,
      super.isOnline,
      super.lastSeen,
      super.metadata,
      super.role,
      super.updatedAt,
      super.subName})
      : super._();

  @override
  User copyWith({
    dynamic createdAt = _Unset,
    dynamic fullName = _Unset,
    String? id,
    dynamic isOnline,
    dynamic imageUrl = _Unset,
    dynamic title = _Unset,
    dynamic lastSeen = _Unset,
    dynamic metadata = _Unset,
    dynamic role = _Unset,
    dynamic updatedAt = _Unset,
    dynamic subName = _Unset,
  }) =>
      _User(
        createdAt: createdAt == _Unset ? this.createdAt : createdAt as int?,
        fullName: fullName == _Unset ? this.fullName : fullName as String?,
        id: id ?? this.id,
        imageUrl: imageUrl == _Unset ? this.imageUrl : imageUrl as String?,
        title: title == _Unset ? this.title : title as String?,
        lastSeen: lastSeen == _Unset ? this.lastSeen : lastSeen as int?,
        isOnline: isOnline == _Unset ? this.isOnline : isOnline as bool?,
        metadata: metadata == _Unset
            ? this.metadata
            : metadata as Map<String, dynamic>?,
        role: role == _Unset ? this.role : role as Role?,
        updatedAt: updatedAt == _Unset ? this.updatedAt : updatedAt as int?,
        subName: subName == _Unset ? this.subName : subName as String?,
      );
}

class _Unset {}
