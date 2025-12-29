class PostModel {
  String id = '';
  String email = '';
  String fcm = '';
  String userName = '';
  String userImage = '';
  String userId = '';
  String description = '';
  String postImage = '';
  bool public = true;
  DateTime creationDate = DateTime.now();
  List<dynamic> postLikes = []; // List of comments
  int likes = 0; // Number of likes for the post
  List<CommentModel> comments = []; // List of comments

  PostModel();

  PostModel.toModel(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'] ?? '';
    email = jsonMap['email'] ?? '';
    fcm = jsonMap['fcm'] ?? '';
    userId = jsonMap['userId'] ?? '';
    userName = jsonMap['userName'] ?? '';
    userImage = jsonMap['userImage'] ?? '';
    description = jsonMap['description'] ?? '';
    postImage = jsonMap['postImage'] ?? '';
    postLikes = jsonMap['postLikes'] ?? [];
    public = jsonMap['public'] ?? true;

    creationDate = jsonMap['creationDate'] != null
        ? DateTime.parse(jsonMap['creationDate'])
        : DateTime.now();

    // Deserialize likes
    likes = jsonMap['likes'] ?? 0;

    // Deserialize comments
    if (jsonMap['comments'] != null) {
      comments = (jsonMap['comments'] as List)
          .map((comment) => CommentModel.toModel(comment))
          .toList();
    }
  }

  Map<String, dynamic> toJSON() {
    return {
      'id': id,
      'email': email,
      'fcm': fcm,
      'userId': userId,
      'postLikes': postLikes,
      'userName': userName,
      'userImage': userImage,
      'description': description,
      'postImage': postImage,
      'public': public,
      'creationDate': creationDate.toIso8601String(),
      'likes': likes,
      'comments': comments.map((comment) => comment.toJSON()).toList(),
    };
  }
}

class CommentModel {
  String userId = '';
  String userName = '';
  String userImage = '';
  String text = '';
  DateTime creationDate = DateTime.now();

  CommentModel();

  CommentModel.toModel(Map<String, dynamic> jsonMap) {
    userId = jsonMap['userId'] ?? '';
    userName = jsonMap['userName'] ?? '';
    userImage = jsonMap['userImage'] ?? '';
    text = jsonMap['text'] ?? '';
    creationDate = jsonMap['creationDate'] != null
        ? DateTime.parse(jsonMap['creationDate'])
        : DateTime.now();
  }

  Map<String, dynamic> toJSON() {
    return {
      'userId': userId,
      'userName': userName,
      'userImage': userImage,
      'text': text,
      'creationDate': creationDate.toIso8601String(),
    };
  }
}