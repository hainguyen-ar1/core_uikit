import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:com_uikit/chat/models/data/message.dart';
import 'package:com_uikit/chat/models/data/messages/custom_message.dart';
import 'package:com_uikit/chat/models/data/messages/file_message.dart';
import 'package:com_uikit/chat/models/data/messages/image_message.dart';
import 'package:com_uikit/chat/models/data/messages/partial_custom.dart';
import 'package:com_uikit/chat/models/data/messages/partial_file.dart';
import 'package:com_uikit/chat/models/data/messages/partial_image.dart';
import 'package:com_uikit/chat/models/data/messages/partial_text.dart';
import 'package:com_uikit/chat/models/data/messages/system_message.dart';
import 'package:com_uikit/chat/models/data/messages/text_message.dart';
import 'package:com_uikit/chat/models/data/room.dart';
import 'package:com_uikit/chat/models/data/user.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_chat_core_config.dart';
import 'util.dart';

/// Provides access to Firebase chat data. Singleton, use
/// FirebaseChatCore.instance to aceess methods.
class FirebaseChatCore {
  FirebaseChatCore._privateConstructor();

  FirebaseChatCore({required this.firebaseUser});

  /// Config to set custom names for rooms and users collections. Also
  /// see [FirebaseChatCoreConfig].
  FirebaseChatCoreConfig config = const FirebaseChatCoreConfig(
    null,
    'rooms',
    'users',
  );

  /// Current logged in user in Firebase. Does not update automatically.
  /// Use [FirebaseAuth.authStateChanges] to listen to the state changes.
  User? firebaseUser;

  /// Singleton instance.
  static final FirebaseChatCore instance =
      FirebaseChatCore._privateConstructor();

  /// Gets proper [FirebaseFirestore] instance.
  FirebaseFirestore getFirebaseFirestore() => config.firebaseAppName != null
      ? FirebaseFirestore.instanceFor(
          app: Firebase.app(config.firebaseAppName!),
        )
      : FirebaseFirestore.instance;

  /// Sets custom config to change default names for rooms
  /// and users collections. Also see [FirebaseChatCoreConfig].
  void setConfig(FirebaseChatCoreConfig firebaseChatCoreConfig) {
    config = firebaseChatCoreConfig;
  }

  /// Creates a chat group room with [users]. Creator is automatically
  /// added to the group. [name] is required and will be used as
  /// a group name. Add an optional [imageUrl] that will be a group avatar
  /// and [metadata] for any additional custom data.
  Future<Room> createGroupRoom({
    Role creatorRole = Role.user,
    String? imageUrl,
    Map<String, dynamic>? metadata,
    required String name,
    required List<User> users,
  }) async {
    final fu = firebaseUser;
    if (fu == null) return Future.error('User does not exist');

    final currentUser = await fetchUser(
      getFirebaseFirestore(),
      firebaseUser!.id,
      config.usersCollectionName,
      role: creatorRole.toShortString(),
    );

    final roomUsers = ([User.fromJson(currentUser)] + users);
    final userIds = roomUsers.map((u) => u.id).toList()..sort();

    final room = await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .add({
      'createdAt': FieldValue.serverTimestamp(),
      'imageUrl': imageUrl,
      'metadata': metadata,
      'name': name,
      'isActive': true,
      'isStarted': true,
      'type': RoomType.group.toShortString(),
      'updatedAt': FieldValue.serverTimestamp(),
      'recentMessage': 'Group has been created',
      "recentMessageSender": firebaseUser?.fullName,
      'userIds': userIds.reversed.toList(),
      'onlineUsers': [firebaseUser!.id],
      'readedUsers': [firebaseUser!.id],
      'userRoles': roomUsers.fold<Map<String, String?>>(
        {},
        (previousValue, user) => {
          ...previousValue,
          user.id: user.role?.toShortString(),
        },
      ),
    });

    return Room(
      id: room.id,
      imageUrl: imageUrl,
      metadata: metadata,
      name: name,
      type: RoomType.group,
      users: roomUsers,
    );
  }

  Future<Room?> checkGroupRoom({
    Role creatorRole = Role.user,
    required List<User> users,
  }) async {
    final fu = firebaseUser;
    if (fu == null) return Future.error('User does not exist');

    final currentUser = await fetchUser(
      getFirebaseFirestore(),
      firebaseUser!.id,
      config.usersCollectionName,
      role: creatorRole.toShortString(),
    );

    final userIds = ([User.fromJson(currentUser)] + users)
        .map((u) => u.id)
        .toList()
      ..sort();

    final roomQuery = await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .where('type', isEqualTo: RoomType.group.toShortString())
        .where('userIds', isEqualTo: userIds.reversed.toList())
        .where('isActive', isEqualTo: true)
        .limit(1)
        .get();

    // Check if room already exist.
    if (roomQuery.docs.isNotEmpty) {
      final room = (await processRoomsQuery(
        fu,
        getFirebaseFirestore(),
        roomQuery,
        config.usersCollectionName,
      ))
          .first;

      return room;
    } else {
      return null;
    }
  }

  /// Creates a direct chat for 2 people. Add [metadata] for any additional
  /// custom data.
  Future<Room> createRoom(
    User otherUser, {
    Map<String, dynamic>? metadata,
  }) async {
    final fu = firebaseUser;

    if (fu == null) return Future.error('User does not exist');

    // Sort two user ids array to always have the same array for both users,
    // this will make it easy to find the room if exist and make one read only.
    final userIds = [fu.id, otherUser.id]..sort();

    final roomQuery = await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .where('type', isEqualTo: RoomType.direct.toShortString())
        .where('userIds', isEqualTo: userIds)
        .where('isActive', isEqualTo: true)
        .limit(1)
        .get();

    // Check if room already exist.
    if (roomQuery.docs.isNotEmpty) {
      final room = (await processRoomsQuery(
        fu,
        getFirebaseFirestore(),
        roomQuery,
        config.usersCollectionName,
      ))
          .first;

      return room;
    }

    // To support old chats created without sorted array,
    // try to check the room by reversing user ids array.
    final oldRoomQuery = await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .where('type', isEqualTo: RoomType.direct.toShortString())
        .where('userIds', isEqualTo: userIds.reversed.toList())
        .where('isActive', isEqualTo: true)
        .limit(1)
        .get();

    // Check if room already exist.
    if (oldRoomQuery.docs.isNotEmpty) {
      final room = (await processRoomsQuery(
        fu,
        getFirebaseFirestore(),
        oldRoomQuery,
        config.usersCollectionName,
      ))
          .first;

      return room;
    }

    final currentUser = await fetchUser(
      getFirebaseFirestore(),
      fu.id,
      config.usersCollectionName,
    );

    final users = [User.fromJson(currentUser), otherUser];

    // Create new room with sorted user ids array.
    final room = await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .add({
      'createdAt': FieldValue.serverTimestamp(),
      'imageUrl': null,
      'metadata': metadata,
      'name': null,
      'isActive': true,
      'isStarted': false,
      'type': RoomType.direct.toShortString(),
      'updatedAt': FieldValue.serverTimestamp(),
      'recentMessage': 'Group has been created',
      "recentMessageSender": firebaseUser?.fullName,
      'userIds': userIds,
      'onlineUsers': [firebaseUser!.id],
      'readedUsers': [firebaseUser!.id],
      'userRoles': null,
    });

    return Room(
      id: room.id,
      metadata: metadata,
      type: RoomType.direct,
      users: users,
    );
  }

  /// Creates [User] in Firebase to store name and avatar used on
  /// rooms list.
  Future<void> createUserInFirestore(
      {required User user, bool isMe = false}) async {
    final currentUserQuery = await getFirebaseFirestore()
        .collection(config.usersCollectionName)
        .where('id', isEqualTo: user.id)
        .where('role', isEqualTo: user.role?.toShortString())
        .limit(1)
        .get();

    // Check if room already exist.
    if (currentUserQuery.docs.isNotEmpty) {
      final currentUser =
          User.fromJson(currentUserQuery.docs.firstOrNull!.data());
      if (isMe) {
        firebaseUser = currentUser;
      }
    } else {
      await getFirebaseFirestore()
          .collection(config.usersCollectionName)
          .doc(user.id)
          .set({
        'createdAt': FieldValue.serverTimestamp(),
        'fullName': user.fullName,
        'imageUrl': user.imageUrl,
        'title': user.title,
        'subName': user.subName,
        'lastSeen': FieldValue.serverTimestamp(),
        'metadata': user.metadata,
        'role': user.role?.toShortString(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      if (isMe) {
        firebaseUser = user;
      }
    }
    log('FIBASE USER ID------------------->: ${firebaseUser?.id ?? ''}');
  }

  /// Creates [User] in Firebase to store name and avatar used on
  /// rooms list.
  Future<void> createListUserInFirestore(
      {required List<User> users, bool isMe = false}) async {
    final batch = getFirebaseFirestore().batch();

    for (var user in users) {
      var userRef = getFirebaseFirestore()
          .collection(config.usersCollectionName)
          .doc(user.id);
      batch.set(userRef, {
        'createdAt': FieldValue.serverTimestamp(),
        'fullName': user.fullName,
        'imageUrl': user.imageUrl,
        'title': user.title,
        'subName': user.subName,
        'lastSeen': FieldValue.serverTimestamp(),
        'metadata': user.metadata,
        'role': user.role?.toShortString(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    return batch.commit();
  }

  /// Removes message document.
  Future<void> deleteMessage(String roomId, String messageId) async {
    await getFirebaseFirestore()
        .collection('${config.roomsCollectionName}/$roomId/messages')
        .doc(messageId)
        .delete();
  }

  /// Removes room document.
  Future<void> deleteRoom(String roomId) async {
    await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .doc(roomId)
        .update({
      'isActive': false,
    });
  }

  /// Removes [User] from `users` collection in Firebase.
  Future<void> deleteUserFromFirestore(String userId) async {
    await getFirebaseFirestore()
        .collection(config.usersCollectionName)
        .doc(userId)
        .delete();
  }

  /// Returns a stream of messages from Firebase for a given room.
  Stream<List<Message>> messages(
    Room room, {
    List<Object?>? endAt,
    List<Object?>? endBefore,
    int? limit,
    List<Object?>? startAfter,
    List<Object?>? startAt,
  }) {
    var query = getFirebaseFirestore()
        .collection('${config.roomsCollectionName}/${room.id}/messages')
        .orderBy('createdAt', descending: true);

    if (endAt != null) {
      query = query.endAt(endAt);
    }

    if (endBefore != null) {
      query = query.endBefore(endBefore);
    }

    if (limit != null) {
      query = query.limit(limit);
    }

    if (startAfter != null) {
      query = query.startAfter(startAfter);
    }

    if (startAt != null) {
      query = query.startAt(startAt);
    }

    return query.snapshots().map(
          (snapshot) => snapshot.docs.fold<List<Message>>(
            [],
            (previousValue, doc) {
              final data = doc.data();
              final author = room.users.firstWhere(
                (u) => u.id == data['authorId'],
                orElse: () => User(id: data['authorId'] as String),
              );

              data['author'] = author.toJson();
              data['createdAt'] = data['createdAt']?.millisecondsSinceEpoch;
              data['id'] = doc.id;
              data['updatedAt'] = data['updatedAt']?.millisecondsSinceEpoch;

              return [...previousValue, Message.fromJson(data)];
            },
          ),
        );
  }

  /// Returns a stream of changes in a room from Firebase.
  Stream<Room> room(String roomId) {
    final fu = firebaseUser;

    if (fu == null) return const Stream.empty();

    return getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .doc(roomId)
        .snapshots()
        .asyncMap(
          (doc) => processRoomDocument(
            doc,
            fu,
            getFirebaseFirestore(),
            config.usersCollectionName,
          ),
        );
  }

  /// Returns a stream of rooms from Firebase. Only rooms where current
  /// logged in user exist are returned. [orderByUpdatedAt] is used in case
  /// you want to have last modified rooms on top, there are a couple
  /// of things you will need to do though:
  /// 1) Make sure `updatedAt` exists on all rooms
  /// 2) Write a Cloud Function which will update `updatedAt` of the room
  /// when the room changes or new messages come in
  /// 3) Create an Index (Firestore Database -> Indexes tab) where collection ID
  /// is `rooms`, field indexed are `userIds` (type Arrays) and `updatedAt`
  /// (type Descending), query scope is `Collection`.
  Stream<List<Room>> rooms({bool orderByUpdatedAt = true}) {
    final fu = firebaseUser;

    if (fu == null) return const Stream.empty();

    final collection = getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .where('userIds', arrayContains: fu.id)
        .where('isStarted', isEqualTo: true)
        .where('isActive', isEqualTo: true);

    return collection.snapshots().asyncMap(
          (query) => processRoomsQuery(
            fu,
            getFirebaseFirestore(),
            query,
            config.usersCollectionName,
          ),
        );
  }

  /// Sends a message to the Firestore. Accepts any partial message and a
  /// room ID. If arbitraty data is provided in the [partialMessage]
  /// does nothing.
  void sendMessage(dynamic partialMessage, String roomId) async {
    if (firebaseUser == null) return;

    Message? message;
    String recentMessage = '';

    if (partialMessage is PartialCustom) {
      message = CustomMessage.fromPartial(
        author: User(id: firebaseUser!.id),
        id: '',
        partialCustom: partialMessage,
      );
    } else if (partialMessage is PartialFile) {
      recentMessage = 'File';
      message = FileMessage.fromPartial(
        author: User(id: firebaseUser!.id),
        id: '',
        partialFile: partialMessage,
      );
    } else if (partialMessage is PartialImage) {
      recentMessage = 'Image';
      message = ImageMessage.fromPartial(
        author: User(id: firebaseUser!.id),
        id: '',
        partialImage: partialMessage,
      );
    } else if (partialMessage is PartialText) {
      recentMessage = partialMessage.text;
      message = TextMessage.fromPartial(
        author: User(id: firebaseUser!.id),
        id: '',
        partialText: partialMessage,
      );
    }

    if (message != null) {
      final messageMap = message.toJson();
      messageMap.removeWhere((key, value) => key == 'author' || key == 'id');
      messageMap['authorId'] = firebaseUser!.id;
      messageMap['createdAt'] = FieldValue.serverTimestamp();
      messageMap['updatedAt'] = FieldValue.serverTimestamp();

      await getFirebaseFirestore()
          .collection('${config.roomsCollectionName}/$roomId/messages')
          .add(messageMap);

      await getFirebaseFirestore()
          .collection(config.roomsCollectionName)
          .doc(roomId)
          .update({
        'updatedAt': FieldValue.serverTimestamp(),
        'isStarted': true,
        'recentMessage': recentMessage,
        'readedUsers': [firebaseUser!.id],
        "recentMessageSender": firebaseUser?.fullName
      });
    }
  }

  /// Updates a message in the Firestore. Accepts any message and a
  /// room ID. Message will probably be taken from the [messages] stream.
  void updateMessage(Message message, String roomId) async {
    if (firebaseUser == null) return;
    if (message.author.id != firebaseUser!.id) return;

    final messageMap = message.toJson();
    messageMap.removeWhere(
      (key, value) => key == 'author' || key == 'createdAt' || key == 'id',
    );
    messageMap['authorId'] = message.author.id;
    messageMap['updatedAt'] = FieldValue.serverTimestamp();

    await getFirebaseFirestore()
        .collection('${config.roomsCollectionName}/$roomId/messages')
        .doc(message.id)
        .update(messageMap);
  }

  /// Updates a room in the Firestore. Accepts any room.
  /// Room will probably be taken from the [rooms] stream.
  void updateRoom(Room room) async {
    if (firebaseUser == null) return;

    final roomMap = room.toJson();
    roomMap.removeWhere((key, value) =>
        key == 'createdAt' ||
        key == 'id' ||
        key == 'lastMessages' ||
        key == 'users');

    // if (room.type == RoomType.direct) {
    //   roomMap['imageUrl'] = null;
    //   roomMap['name'] = null;
    // }

    roomMap['lastMessages'] = room.lastMessages?.map((m) {
      final messageMap = m.toJson();

      messageMap.removeWhere((key, value) =>
          key == 'author' ||
          key == 'createdAt' ||
          key == 'id' ||
          key == 'updatedAt');

      messageMap['authorId'] = m.author.id;

      return messageMap;
    }).toList();
    roomMap['updatedAt'] = FieldValue.serverTimestamp();
    roomMap['userIds'] = room.users.map((u) => u.id).toList();

    await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .doc(room.id)
        .update(roomMap);
  }

  /// Returns a stream of all users from Firebase.
  Stream<List<User>> users() {
    if (firebaseUser == null) return const Stream.empty();
    return getFirebaseFirestore()
        .collection(config.usersCollectionName)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.fold<List<User>>(
            [],
            (previousValue, doc) {
              if (firebaseUser!.id == doc.id) return previousValue;

              final data = doc.data();

              data['createdAt'] = data['createdAt']?.millisecondsSinceEpoch;
              data['id'] = doc.id;
              data['lastSeen'] = data['lastSeen']?.millisecondsSinceEpoch;
              data['updatedAt'] = data['updatedAt']?.millisecondsSinceEpoch;

              return [...previousValue, User.fromJson(data)];
            },
          ),
        );
  }

  Future<void> addMember(
      String roomId, String recentMessage, List<User> listUser,
      {String? groupName}) async {
    if (firebaseUser == null) return;
    // String recentMessage =
    //     '${firebaseUser?.fullName ?? ''} added ${listUser.map((e) => e.fullName).join(', ')} to group.';
    Message? message = SystemMessage.fromPartial(
      author: User(id: firebaseUser!.id),
      id: '',
      partialText: PartialText(text: recentMessage),
    );

    final messageMap = message.toJson();
    messageMap.removeWhere((key, value) => key == 'author' || key == 'id');
    messageMap['authorId'] = firebaseUser!.id;
    messageMap['createdAt'] = FieldValue.serverTimestamp();
    messageMap['updatedAt'] = FieldValue.serverTimestamp();
    final userIds = listUser.map((u) => u.id).toList()..sort();
    final roles = listUser.fold<Map<String, String?>>(
      {},
      (previousValue, user) => {
        ...previousValue,
        user.id: user.role?.toShortString(),
      },
    );
    await getFirebaseFirestore()
        .collection('${config.roomsCollectionName}/$roomId/messages')
        .add(messageMap);

    await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .doc(roomId)
        .update({
      'updatedAt': FieldValue.serverTimestamp(),
      'recentMessage': recentMessage,
      'name': groupName,
      'type': RoomType.group.toShortString(),
      'userIds': userIds.reversed.toList(),
      'readedUsers': [firebaseUser!.id],
      'userRoles': roles,
      "recentMessageSender": firebaseUser?.fullName
    });
  }

  Future<void> onlineGroup({required String roomId}) async {
    if (firebaseUser == null) return;
    await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .doc(roomId)
        .update({
      'onlineUsers': FieldValue.arrayUnion([firebaseUser!.id]),
      'readedUsers': FieldValue.arrayUnion([firebaseUser!.id]),
    }).then((value) {
      print("ONLINE");
    }).catchError((error) {
      print("Lỗi khi thêm giá trị: $error");
    });
  }

  Future<void> markAsRead({required String roomId}) async {
    if (firebaseUser == null) return;
    await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .doc(roomId)
        .update({
      'readedUsers': FieldValue.arrayUnion([firebaseUser!.id]),
    }).then((value) {
      print("ONLINE");
    }).catchError((error) {
      print("Lỗi khi thêm giá trị: $error");
    });
  }

  Future<void> oflineGroup({required String roomId}) async {
    if (firebaseUser == null) return;
    await getFirebaseFirestore()
        .collection(config.roomsCollectionName)
        .doc(roomId)
        .update({
      'onlineUsers': FieldValue.arrayRemove([firebaseUser!.id]),
      'readedUsers': FieldValue.arrayUnion([firebaseUser!.id]),
    }).then((value) {
      print("OFFLINE");
    }).catchError((error) {
      print("Lỗi khi xóa giá trị: $error");
    });
  }
}
