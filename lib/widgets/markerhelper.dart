import 'package:get_storage/get_storage.dart';

class MarkerModel {
  final String userId;
  final String profileImage;
  final String timelineStatus;
  final double lat;
  final double lng;

  MarkerModel({
    required this.userId,
    required this.profileImage,
    required this.timelineStatus,
    required this.lat,
    required this.lng,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'profileImage': profileImage,
      'timelineStatus': timelineStatus,
      'lat': lat,
      'lng': lng,
    };
  }

  factory MarkerModel.fromMap(Map<String, dynamic> map) {
    return MarkerModel(
      userId: map['userId'],
      profileImage: map['profileImage'],
      timelineStatus: map['timelineStatus'],
      lat: map['lat'],
      lng: map['lng'],
    );
  }
}

class LocalMarkerStorage {
  static final _box = GetStorage();
  static const String _key = 'customMarkers';

  static Future<void> saveMarkers(List<MarkerModel> markers) async {
    final list = markers.map((e) => e.toMap()).toList();
    await _box.write(_key, list);
  }

  static List<MarkerModel> fetchMarkers() {
    final list = _box.read<List<dynamic>>(_key);
    if (list == null) return [];
    return list.map((e) => MarkerModel.fromMap(Map<String, dynamic>.from(e))).toList();
  }
}