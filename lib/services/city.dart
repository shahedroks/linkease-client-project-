import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:google_maps_flutter/google_maps_flutter.dart';

Future<LatLng?> getLatLngFromLocation(String location) async {
  final String url =
      "https://nominatim.openstreetmap.org/search?format=json&q=$location";

  try {
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "User-Agent":
            "LinkEase/1.0 (abdmuqeetk.69@email.com)" // Add a valid User-Agent
      },
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);

      if (data.isNotEmpty) {
        double lat = double.parse(data[0]['lat']);
        double lon = double.parse(data[0]['lon']);
        return LatLng(lat, lon);
      } else {
        print("No results found for $location");
        return null;
      }
    } else {
      print(
          "Failed to fetch location data. Status code: ${response.statusCode}");
      return null;
    }
  } catch (e) {
    print("Error: $e");
    return null;
  }
}
