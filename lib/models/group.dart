import 'package:traveler/models/user.dart';

class GroupModel {
  String id = '';
  String ownerId = "";
  String ownerImage = "";
  bool public = false;
  String groupName = '';
  String description = '';
  String groupFor = '';
  String country = '';
  String language = '';
  List<dynamic> topics = []; // Add a list of topics
  DateTime creationDate = DateTime.now();

  GroupModel();

  GroupModel.toModel(jsonMap) {
    id = jsonMap['id'];
    groupName = jsonMap['groupName'];
    description = jsonMap['description'];
    groupFor = jsonMap['groupFor'];
    country = jsonMap['country'];
    language = jsonMap['language'];
    public = jsonMap['public'];
    ownerImage = jsonMap['ownerImage'];
    ownerId = jsonMap['ownerId'];
    topics = List<String>.from(jsonMap['topics'] ?? []);
    creationDate = jsonMap['creationDate'].toDate();
  }

  Map<String, dynamic> toJSON() {
    return {
      'id': id,
      'groupName': groupName,
      'description': description,
      'country': country,
      'groupFor': groupFor,
      'ownerImage': ownerImage,
      'language': language,
      'ownerId': ownerId,
      'public': public,
      'topics': topics,
      'creationDate': creationDate,
      'searchParameter': generateArray(groupName),
    };
  }
}