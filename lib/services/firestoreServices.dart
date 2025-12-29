import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/group.dart';
import 'package:traveler/models/notification.dart';
import 'package:traveler/models/post.dart';
import 'package:traveler/models/user.dart';

import 'api/firestoreApi.dart';

class FirestoreServices {
  final FirestoreApi _instance = FirestoreApi();
  
  FirebaseFirestore get i {
    try {
      return FirebaseFirestore.instance;
    } catch (e) {
      throw Exception('Firebase Firestore not available: $e');
    }
  }
  Future<String> getFcm(String userId) async {
    try {
      DocumentSnapshot<Map<String, dynamic>> temp =
          await i.collection('users').doc(userId).get();
      return temp['fcm'] ?? "";
    } catch (_) {
      return "";
    }
  }

  setNotification(NotificationModel noti) async {
    await _instance.postANode(
        path: 'notifications/${noti.id}', data: noti.toMap());
  }

  Future<void> deleteUser(String uId) async {
    await _instance.deleteANode(path: 'users/$uId');
  }

  Future<Map<String, dynamic>> getChatMessageCountWithFirstSender(
      String friendId) async {
    try {
      final CollectionReference chatCollection = i
          .collection('users')
          .doc(currentUser.id)
          .collection("chat")
          .doc(friendId)
          .collection("messages");

      final QuerySnapshot snapshot = await chatCollection.get();

      int messageCount = snapshot.size;
      String firstSenderId = "";

      // Check if there are any messages in the chat.
      if (messageCount > 0) {
        Map<String, dynamic> firstMessageData =
            snapshot.docs.first.data() as Map<String, dynamic>;

        if (firstMessageData.containsKey('ownerId')) {
          firstSenderId = firstMessageData['ownerId'] as String;
        }
      }

      print('Debug - Entire Snapshot: ${snapshot.toString()}');
      print('Debug - Message Count: $messageCount');
      print('Debug - First Sender ID: $firstSenderId');

      return {'messageCount': messageCount, 'firstSenderId': firstSenderId};
    } catch (e) {
      print('Error retrieving chat message count: $e');
      return {'messageCount': 0, 'firstSenderId': ""};
    }
  }

  follow(UserModel user) async {
    await _instance.postANode(
        path: 'users/${currentUser.id}', data: currentUser.toJSON());
    await _instance.postANode(
        path: 'users/${currentUser.id}/following/${user.id}',
        data: user.toJSON());
    //add follower to friend
    await _instance.postANode(path: 'users/${user.id}', data: user.toJSON());
    await _instance.postANode(
        path: 'users/${user.id}/follower/${currentUser.id}',
        data: currentUser.toJSON());
  }

  unfollow(UserModel user) async {
    await _instance.postANode(
        path: 'users/${currentUser.id}', data: currentUser.toJSON());
    await _instance.deleteANode(
        path: 'users/${currentUser.id}/following/${user.id}');
    //remove follower to friend
    await _instance.postANode(path: 'users/${user.id}', data: user.toJSON());
    await _instance.deleteANode(
        path: 'users/${user.id}/follower/${currentUser.id}');
  }

  Future<UserModel?> getRandomUserModel(String currentUserId) async {
    try {
      QuerySnapshot querySnapshot = await i
          .collection("users")
          .where('userRole', isEqualTo: 2)
          // .where('id',isEqualTo: "mt1Q1RDr6gcfpOYboNnMGIObuYk1")

          .get();

      List<UserModel> users = querySnapshot.docs.map((doc) {
        return UserModel.toModel(doc.data() as Map<String, dynamic>);
      }).toList();

      // Filter out the current user
      users.removeWhere((user) => user.id == currentUserId);

      if (users.isEmpty) {
        return null; // No users found after filtering
      }

      // Select a random user
      final randomIndex = Random().nextInt(users.length);
      return users[randomIndex];
    } catch (e) {
      print('Error fetching users: $e');
      return null; // Return null in case of error
    }
  }

  Future<List<UserModel>> getAllUserModel2() async {
    try {
      QuerySnapshot querySnapshot =
          await i.collection("users").where('userRole', isEqualTo: 1).get();

      List<UserModel> banners = querySnapshot.docs.map((doc) {
        return UserModel.toModel(doc.data() as Map<String, dynamic>);
      }).toList();
      print(banners.length);
      return banners;
    } catch (e) {
      print('Error fetching categories: $e');
      return [];
    }
  }

  Future<List<UserModel>> getAllUserModel() async {
    try {
      QuerySnapshot querySnapshot =
          await i.collection("users").where('userRole', isEqualTo: 1).get();

      List<UserModel> users = querySnapshot.docs.map((doc) {
        return UserModel.toModel(doc.data() as Map<String, dynamic>);
      }).toList();
      print(users.length);
      return users;
    } catch (e) {
      print('Error fetching categories: $e');
      return [];
    }
  }

  registerUser() async {
    await _instance.postANode(
        path: 'users/${currentUser.id}', data: currentUser.toJSON());
  }

  Future<bool> deleteSpecie(id) async {
    return await _instance.deleteANode(path: 'species/$id');
  }

  Future<bool> deletePlan(id) async {
    return await _instance.deleteANode(path: 'planes/$id');
  }

  Future<bool> deleteLocation(id) async {
    return await _instance.deleteANode(path: 'location/$id');
  }

  updateUser(UserModel user) async {
    await _instance.updateANode(path: 'users/${user.id}', data: user.toJSON());
  }

  Future<void> updateUserSchedule(UserModel user,
      {bool updateSchedule = false}) async {
    // Convert the user model to a JSON map
    Map<String, dynamic> userData = user.toJSON();

    await _instance.updateANode(
      path: 'users/${user.id}',
      data: userData,
    );
  }

  searchUsers(String key) {
    return _instance.fetchCollectionSnapshort(path: 'users');
  }

  updateUserRole(String userId, int newRole) async {
    await _instance.updateANode(
      path: 'users/$userId',
      data: {
        'userRole': newRole,
      },
    );
  }

  cancelBookingStatus(String bookId, String reason) async {
    await _instance.updateANode(
      path: 'bookings/$bookId',
      data: {'status': 3, 'cancelReason': reason},
    );
  }

  updateBookingStatus(String bookId, int status) async {
    await _instance.updateANode(
      path: 'bookings/$bookId',
      data: {
        'status': status,
      },
    );
  }

  Future<bool> checkEmailExist(String email) async {
    try {
      List<MyResponse> list = await _instance.fetchCollection(
          path: 'users', filter: {'email': email.toLowerCase()});
      if (list.isEmpty) {
        return false;
      } else {
        return true;
      }
    } catch (e) {
      print(e);
      return true;
    }
  }

  Future<bool> checkUserNameExist(String email) async {
    try {
      List<MyResponse> list = await _instance.fetchCollection(
          path: 'users', filter: {'username': email.toLowerCase()});
      if (list.isEmpty) {
        return false;
      } else {
        return true;
      }
    } catch (e) {
      print(e);
      return true;
    }
  }

  Future<UserModel?> getUser(String uId) async {
    MyResponse response = await _instance.fetchANode(path: 'users/$uId');
    if (response.success) {
      return UserModel.toModel(response.data);
    }
    return null;
  }

  Future<GroupModel?> getGroup(String uId) async {
    MyResponse response = await _instance.fetchANode(path: 'groups/$uId');
    if (response.success) {
      return GroupModel.toModel(response.data);
    }
    return null;
  }

/*
FirebaseFirestore.instance
                          .collection('groups') */
  Future<PostModel?> getPost(String uId) async {
    MyResponse response = await _instance.fetchANode(path: 'posts/$uId');
    if (response.success) {
      return PostModel.toModel(response.data);
    }
    return null;
  }

  updateGroup(GroupModel user) async {
    await _instance.updateANode(path: 'groups/${user.id}', data: user.toJSON());
  }

  List<String> generateArray(String name, [bool subSearch = false]) {
    name = name.toLowerCase();
    List<String> list = [];
    for (int i = 0; i < name.length; i++) {
      list.add(name.substring(0, i + 1));
    }
    if (subSearch) {
      for (String test in name.split(' ')) {
        for (int i = 0; i < test.length; i++) {
          list.add(test.substring(0, i + 1));
        }
      }
    }
    return list;
  }
}

class MyResponse {
  bool success;
  dynamic data;
  MyResponse({this.success = false, this.data});
}

class FriendFirestoreServices {
  final FirestoreApi _instance = FirestoreApi();
  
  FirebaseFirestore get i {
    try {
      return FirebaseFirestore.instance;
    } catch (e) {
      throw Exception('Firebase Firestore not available: $e');
    }
  }

  /// Send a friend request
  Future<void> sendRequest(UserModel user) async {
    currentUser.requestsSent.add(user.id);
    user.requestsRecived.add(currentUser.id);

    await Future.wait([
      _instance.postANode(
          path: 'users/${currentUser.id}', data: currentUser.toJSON()),
      _instance.postANode(path: 'users/${user.id}', data: user.toJSON()),
    ]);
  }

  /// Accept a friend request
  Future<void> acceptRequest(UserModel user) async {
    currentUser.friends.add(user.id);
    user.friends.add(currentUser.id);

    // Remove from pending requests
    currentUser.requestsRecived.remove(user.id);
    user.requestsSent.remove(currentUser.id);

    await Future.wait([
      _instance.postANode(
          path: 'users/${currentUser.id}', data: currentUser.toJSON()),
      _instance.postANode(path: 'users/${user.id}', data: user.toJSON()),
    ]);
  }

  /// Cancel a sent friend request
  Future<void> cancelRequest(UserModel user) async {
    currentUser.requestsSent.remove(user.id);
    user.requestsRecived.remove(currentUser.id);

    await Future.wait([
      _instance.postANode(
          path: 'users/${currentUser.id}', data: currentUser.toJSON()),
      _instance.postANode(path: 'users/${user.id}', data: user.toJSON()),
    ]);
  }

  /// Unfriend a user
  Future<void> unFriends(UserModel user) async {
    currentUser.friends.remove(user.id);
    user.friends.remove(currentUser.id);

    await Future.wait([
      _instance.postANode(
          path: 'users/${currentUser.id}', data: currentUser.toJSON()),
      _instance.postANode(path: 'users/${user.id}', data: user.toJSON()),
    ]);
  }
}
