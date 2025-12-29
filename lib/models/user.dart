import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String id = '';
  String email = '';
  String fcm = '';
  String firstName = '';
  String fb = '';
  String insta = '';
  String x = '';
  String lastName = '';
  String username = '';
  String gender = '';
  String countryName = '';
  String age = '';
  String bio = '';
  String timelineStatus = '';
  String initialPassword = '';
  bool enable = false;
  bool isNew = true;
  bool publicRoutes = true;
  bool online = false;
  String name = '';
  String children = '';
  String profileImage = '';
  String address = '';
  GeoPoint? location;
  double hoz = 0.0, ver = 0.0;
  List<dynamic> images = [];

  List<dynamic> childrens = [];
  List<dynamic> groupsJoined = [];
  List<dynamic> followers = [];
  List<dynamic> friends = [];
  List<dynamic> msgFriends = [];
  List<dynamic> matches = [];
  List<dynamic> following = [];
  List<dynamic> interests = [];
  List<dynamic> preferedAccomodations = [];
  List<dynamic> connectionTypes = [];
  List<dynamic> preferedRegions = [];
  List<dynamic> travelerKinds = [];
  List<dynamic> languages = [];
  List<dynamic> requestsSent = [];
  List<dynamic> requestsRecived = [];
  List<dynamic> pendingRequests = [];
  List<dynamic> blockedUsers = [];
  String? phone;
  GeoPoint? position;
  String loginType = "email";
  List<RouteModel> routes = [];
  DateTime creationDate = DateTime.now();
  DateTime? dob;

  UserModel();

  UserModel.toModel(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'] ?? '';
    email = jsonMap['email'] ?? '';
    username = jsonMap['username'] ?? '';
    fcm = jsonMap['fcm'] ?? '';
    firstName = jsonMap['firstName'] ?? '';
    msgFriends = jsonMap['msgFriends'] ?? [];
    lastName = jsonMap['lastName'] ?? '';
    address = jsonMap['address'] ?? '';
    requestsRecived = (jsonMap['requestsRecived'] as List<dynamic>?) ?? [];
    requestsSent = (jsonMap['requestsSent'] as List<dynamic>?) ?? [];
    pendingRequests = (jsonMap['pendingRequests'] as List<dynamic>?) ?? [];
    location = jsonMap['location'];
    position = jsonMap['position'] ?? const GeoPoint(0.0, 0.0);
    gender = jsonMap['gender'] ?? '';
    timelineStatus = jsonMap['timelineStatus'] ?? "Hello Let's connect 👋";
    countryName = jsonMap['countryName'] ?? '';
    initialPassword = jsonMap['initialPassword'] ?? '';
    enable = jsonMap['enable'] ?? false;
    online = jsonMap['online'] ?? false;
    isNew = jsonMap['isNew'] ?? true;
    hoz = jsonMap['hoz'] ?? 0.0;
    ver = jsonMap['ver'] ?? 0.0;
    publicRoutes = jsonMap['publicRoutes'] ?? true;
    name = jsonMap['name'] ?? '';
    fb = jsonMap['fb'] ?? '';
    insta = jsonMap['insta'] ?? '';
    x = jsonMap['x'] ?? '';
    age = jsonMap['age'] ?? '23';
    groupsJoined = (jsonMap['groupsJoined'] as List<dynamic>?) ?? [];
    children = jsonMap['children'] ?? '';
    profileImage = jsonMap['profileImage'] ?? '';
    images = (jsonMap['images'] as List<dynamic>?) ?? [];
    interests = (jsonMap['interests'] as List<dynamic>?) ?? [];
    childrens = (jsonMap['childrens'] as List<dynamic>?) ?? [];
    preferedAccomodations =
        (jsonMap['preferedAccomodations'] as List<dynamic>?) ?? [];
    connectionTypes = (jsonMap['connectionTypes'] as List<dynamic>?) ?? [];
    blockedUsers = (jsonMap['blockedUsers'] as List<dynamic>?) ?? [];
    followers = (jsonMap['followers'] as List<dynamic>?) ?? [];
    friends = (jsonMap['friends'] as List<dynamic>?) ?? [];
    bio = jsonMap['bio'] ?? '';
    following = (jsonMap['following'] as List<dynamic>?) ?? [];
    preferedRegions = (jsonMap['preferedRegions'] as List<dynamic>?) ?? [];
    travelerKinds = (jsonMap['travelerKinds'] as List<dynamic>?) ?? [];
    languages = (jsonMap['languages'] as List<dynamic>?) ?? [];
    phone = jsonMap['phone'];
    loginType = jsonMap['loginType'] ?? 'email';

    routes = (jsonMap['routes'] as List<dynamic>?)
            ?.map((route) => RouteModel.toModel(route))
            .toList() ??
        [];

    creationDate = jsonMap['creationDate'] != null
        ? DateTime.tryParse(jsonMap['creationDate']) ?? DateTime.now()
        : DateTime.now();

    dob = jsonMap['dob'] != null ? DateTime.tryParse(jsonMap['dob']) : null;
  }
  UserModel.toSmallModel(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'] ?? '';
    location = jsonMap['location'];
    position = jsonMap['position'] ?? const GeoPoint(0.0, 0.0);
    timelineStatus = jsonMap['timelineStatus'] ?? "Hello Let's connect 👋";
    countryName = jsonMap['countryName'] ?? '';
    hoz = jsonMap['hoz'] ?? 0.0;
    ver = jsonMap['ver'] ?? 0.0;
    publicRoutes = jsonMap['publicRoutes'] ?? true;
    name = jsonMap['name'] ?? '';
    profileImage = jsonMap['profileImage'] ?? '';
    routes = (jsonMap['routes'] as List<dynamic>?)
            ?.map((route) => RouteModel.toModel(route))
            .toList() ??
        [];
  }

  Map<String, dynamic> toJSON() {
    return {
      'id': id,
      'email': email,
      'fcm': fcm,
      'hoz': hoz,
      'blockedUsers': blockedUsers,
      'ver': ver,
      'msgFriends': msgFriends,
      'firstName': firstName,
      'username': username,
      'lastName': lastName,
      'address': address,
      'requestsRecived': requestsRecived,
      'requestsSent': requestsSent,
      'pendingRequests': pendingRequests,
      'location': location,
      'position': position,
      'gender': gender,
      'timelineStatus': timelineStatus,
      'countryName': countryName,
      'initialPassword': initialPassword,
      'enable': enable,
      'online': online,
      'isNew': isNew,
      'publicRoutes': publicRoutes,
      'name': name,
      'fb': fb,
      'insta': insta,
      'x': x,
      'age': age,
      'groupsJoined': groupsJoined,
      'children': children,
      'profileImage': profileImage,
      'images': images,
      'interests': interests,
      'childrens': childrens,
      'preferedAccomodations': preferedAccomodations,
      'connectionTypes': connectionTypes,
      'followers': followers,
      'friends': friends,
      'bio': bio,
      'following': following,
      'preferedRegions': preferedRegions,
      'travelerKinds': travelerKinds,
      'languages': languages,
      'phone': phone,
      'loginType': loginType,
      'routes': routes.map((route) => route.toMap()).toList(),
      'creationDate': creationDate.toIso8601String(),
      'dob': dob?.toIso8601String(),
      'searchParameter': generateArray(name),
    };
  }

  /// Generate search parameters based on the user's name
  List<String> generateArray(String name) {
    if (name.isEmpty) return [];
    List<String> searchParameters = [];
    for (int i = 1; i <= name.length; i++) {
      searchParameters.add(name.substring(0, i).toLowerCase());
    }
    return searchParameters;
  }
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

class RouteModel {
  String name = '';
  double lat = 0.0;
  double lng = 0.0;
  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now().add(const Duration(days: 7));

  RouteModel();

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'lat': lat,
      'lng': lng,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
    };
  }

  RouteModel.toModel(Map<String, dynamic> jsonMap) {
    name = jsonMap['name'] ?? '';
    lat = jsonMap['lat'] ?? 0.0;
    lng = jsonMap['lng'] ?? 0.0;
    startDate = jsonMap['startDate'] != null
        ? DateTime.parse(jsonMap['startDate'])
        : DateTime.now();
    endDate = jsonMap['endDate'] != null
        ? DateTime.parse(jsonMap['endDate'])
        : DateTime.now();
  }
}
