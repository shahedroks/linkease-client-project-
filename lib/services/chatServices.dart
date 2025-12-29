import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:traveler/config/global.dart' show currentUser, isFirebaseAvailable;
import 'package:traveler/models/message.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/services/firestoreServices.dart';

class ChatServices {
  FirebaseFirestore? _instance;
  
  FirebaseFirestore get instance {
    try {
      _instance ??= FirebaseFirestore.instance;
      return _instance!;
    } catch (e) {
      throw Exception('Firebase Firestore not available: $e');
    }
  }

  init() {
    if (!isFirebaseAvailable) return;
    try {
      WidgetsBinding.instance
          .addObserver(LifecycleEventHandler(resumeCallBack: () async {
        if (currentUser.id != "" && isFirebaseAvailable) {
          currentUser.online = true;
          await Get.find<FirestoreServices>().updateUser(currentUser);
        }
      }, detachedCallBack: () async {
        if (currentUser.id != "" && isFirebaseAvailable) {
          currentUser.online = false;
          await Get.find<FirestoreServices>().updateUser(currentUser);
        }
      }));
    } catch (e) {
      print('Error initializing chat services: $e');
    }
  }

  sendMessage(UserModel friend, MessageModel message) async {
    if (!isFirebaseAvailable) return;
    try {
      // Last Message
      Map<String, dynamic> temp = message.toJSON();
      temp["profileImage"] = friend.profileImage;
      temp["userName"] = friend.name;
      temp["isRead"] = false;
      instance
          .collection('users')
          .doc(message.ownerId)
          .collection('chat')
          .doc(message.receiverId)
          .set(temp, SetOptions(merge: true));

      temp["profileImage"] = currentUser.profileImage;
      temp["userName"] = currentUser.name;
      temp["isRead"] = false;
      instance
          .collection('users')
          .doc(message.receiverId)
          .collection('chat')
          .doc(message.ownerId)
          .set(temp, SetOptions(merge: true));

      // Send Message
      instance
          .collection('users')
          .doc(message.ownerId)
          .collection('chat')
          .doc(message.receiverId)
          .collection('messages')
          .doc(message.id)
          .set(message.toJSON(), SetOptions(merge: true));

      instance
          .collection('users')
          .doc(message.receiverId)
          .collection('chat')
          .doc(message.ownerId)
          .collection('messages')
          .doc(message.id)
          .set(message.toJSON(), SetOptions(merge: true));
    } catch (e) {
      print('Error sending message: $e');
    }
  }

  Query conversation() {
    if (!isFirebaseAvailable) {
      // Return empty query if Firebase not available
      return instance.collection('empty').limit(0);
    }
    return instance
        .collection('users')
        .doc(currentUser.id)
        .collection("chat")
        .orderBy('creationDate', descending: true);
  }

  Query searchFriend(String searchKey) {
    if (!isFirebaseAvailable) {
      // Return empty query if Firebase not available
      return instance.collection('empty').limit(0);
    }
    return instance
        .collection('users')
        .where('id', isNotEqualTo: currentUser.id)
        .where('searchName', arrayContains: searchKey)
        .orderBy('id', descending: true);
  }

Future<void> clearConvo(String userId, String otherUserId) async {
  if (!isFirebaseAvailable) return;
  try {
    FirebaseFirestore firestore = instance;
    WriteBatch batch = firestore.batch();

    List<String> userChatPaths = [
      'users/$userId/chat/$otherUserId', 
      'users/$otherUserId/chat/$userId'
    ];

    for (String path in userChatPaths) {
      // Get messages inside the chat
      QuerySnapshot messagesSnapshot =
          await firestore.collection('$path/messages').get();

      for (var messageDoc in messagesSnapshot.docs) {
        batch.delete(messageDoc.reference); // Delete each message
      }

      // Delete the chat document itself
      batch.delete(firestore.doc(path));
    }

    await batch.commit();
  } catch (e) {
    print("Error clearing conversation: $e");
  }
}
  deleteConversation(String userId) async {
    if (!isFirebaseAvailable) return;
    try {
      await instance
          .collection('users')
          .doc(currentUser.id)
          .collection('chat')
          .doc(userId)
          .delete();
      await instance
          .collection('users')
          .doc(userId)
          .collection('chat')
          .doc(currentUser.id)
          .delete();
    } catch (e) {
      print("Error deleting conversation: $e");
    }
  }

  readMessage(UserModel friend, MessageModel message) async {
    if (!isFirebaseAvailable) return;
    try {
      instance
          .collection('users')
          .doc(friend.id)
          .collection('chat')
          .doc(currentUser.id)
          .set({'isRead': true}, SetOptions(merge: true));
      instance
          .collection('users')
          .doc(friend.id)
          .collection('chat')
          .doc(currentUser.id)
          .collection("messages")
          .doc(message.id)
          .set({'isRead': true}, SetOptions(merge: true));
    } catch (e) {
      print("Error reading message: $e");
    }
  }

  Query getFriendMessages(String friendId) {
    if (!isFirebaseAvailable) {
      // Return empty query if Firebase not available
      return instance.collection('empty').limit(0);
    }
    return instance
        .collection('users')
        .doc(currentUser.id)
        .collection("chat")
        .doc(friendId)
        .collection("messages")
        .orderBy('creationDate', descending: true);
  }
}

class LifecycleEventHandler extends WidgetsBindingObserver {
  LifecycleEventHandler({this.resumeCallBack, this.detachedCallBack});

  dynamic resumeCallBack;
  dynamic detachedCallBack;

  @override
  didChangeAppLifecycleState(AppLifecycleState state) async {
    switch (state) {
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        await detachedCallBack();
        break;
      case AppLifecycleState.resumed:
        await resumeCallBack();
        break;
    }
  }
}
