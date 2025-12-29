import 'package:uuid/uuid.dart';

class MessageModel {
  String id = const Uuid().v1();
  String ownerId = "",
      ownerImage = "",
      ownerName = "",
      receiverId = "",
      message = "click to start a chat",
      file = "";
  String? hiringModelId;
  int type = 0; // 1: image  0: text
  bool isRead = false;
  DateTime creationDate = DateTime.now();
  MessageModel();

  MessageModel.toModel(jsonMap) {
    id = jsonMap['id'];
    hiringModelId = jsonMap['hiringModelId'] ?? '';
    ownerImage = jsonMap['ownerImage'] ?? '';
    ownerName = jsonMap['ownerName'] ?? '';
    receiverId = jsonMap['receiverId'];
    type = jsonMap['type'];
    file = jsonMap['file'];
    isRead = jsonMap['isRead'];
    message = jsonMap['message'];
    ownerId = jsonMap['ownerId'];
    creationDate = jsonMap['creationDate'].toDate();
  }

  Map<String, dynamic> toJSON() {
    Map<String, dynamic> jsonMap = <String, dynamic>{};
    jsonMap['id'] = id;
    jsonMap['receiverId'] = receiverId;
    jsonMap['hiringModelId'] = hiringModelId;
    jsonMap['type'] = type;
    jsonMap['ownerImage'] = ownerImage;
    jsonMap['ownerName'] = ownerName;
    jsonMap['file'] = file;
    jsonMap['message'] = message;
    jsonMap['ownerId'] = ownerId;
    jsonMap['isRead'] = isRead;
    jsonMap["creationDate"] = creationDate;
    return jsonMap;
  }
}
