import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:ui' as ui;
import 'package:traveler/config/colors.dart';

Future<BitmapDescriptor> getMarkerIcon(String imagePath, Size size,
    {String? message}) async {
  final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
  final Canvas canvas = Canvas(pictureRecorder);

  final Radius radius = Radius.circular(size.width / 1.8);

  final Paint tagPaint = Paint()..color = Colors.transparent;
  const double tagWidth = 40.0;

  final Paint shadowPaint = Paint()..color = MyColors.primary;
  const double shadowWidth = 15.0;

  final Paint borderPaint = Paint()..color = MyColors.primary;
  const double borderWidth = 3.0;

  const double imageOffset = shadowWidth + borderWidth;

  double messageHeight = 0;

  // Draw message box if message is provided
  // Draw message box if message is provided
  if (message != null && message.isNotEmpty) {
    const double messagePadding = 10.0;
    const double messageBoxHeight = 10.0 * 8; // Increase height by 6x

    messageHeight = messageBoxHeight + messagePadding;

    final Paint messageBoxPaint = Paint()..color = const Color(0xff02B5C1);

    // Draw rectangle above the circle
    final Rect messageRect = Rect.fromLTWH(
      0,
      0,
      messageBoxHeight * 10,
      messageBoxHeight,
    );

    canvas.drawRRect(
      RRect.fromRectAndCorners(
        messageRect,
        topLeft: Radius.circular(10),
        topRight: Radius.circular(10),
      ),
      messageBoxPaint,
    );

    // Draw message text
    final TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: message,
        style: GoogleFonts.nunito(
          color: Colors.white, // White text color
          fontSize: 27, // Adjust font size for better visibility
          fontWeight: FontWeight.bold,
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width);

    textPainter.paint(
      canvas,
      Offset((size.width - textPainter.width) / 2,
          (messageBoxHeight - textPainter.height) / 2),
    );
  }

  // Adjust the Y-offset for the circle and image to account for the message box
  final double circleYOffset = messageHeight;

  // Add shadow circle
  canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(0.0, circleYOffset, size.width, size.height),
        topLeft: radius,
        topRight: radius,
        bottomLeft: radius,
        bottomRight: radius,
      ),
      shadowPaint);

  // Add border circle
  canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(shadowWidth, circleYOffset + shadowWidth,
            size.width - (shadowWidth * 2), size.height - (shadowWidth * 2)),
        topLeft: radius,
        topRight: radius,
        bottomLeft: radius,
        bottomRight: radius,
      ),
      borderPaint);

  // Oval for the image
  Rect oval = Rect.fromLTWH(
    imageOffset,
    circleYOffset + imageOffset,
    size.width - (imageOffset * 2),
    size.height - (imageOffset * 2),
  );

  // Add path for oval image
  canvas.clipPath(Path()..addOval(oval));

  // Add image
  ui.Image image = await getImageFromPath(imagePath);
  paintImage(canvas: canvas, image: image, rect: oval, fit: BoxFit.fill);

  // Convert canvas to image
  final ui.Image markerAsImage = await pictureRecorder
      .endRecording()
      .toImage(size.width.toInt(), (size.height + messageHeight).toInt());

  // Convert image to bytes
  final ByteData? byteData =
      await markerAsImage.toByteData(format: ui.ImageByteFormat.png);
  final Uint8List uint8List = byteData!.buffer.asUint8List();

  return BitmapDescriptor.fromBytes(uint8List);
}

Future<ui.Image> getImageFromPath(String imagePath) async {
  // String imgurl =
  //       vendor.profileImg;
  Uint8List bytes =
      (await NetworkAssetBundle(Uri.parse(imagePath)).load(imagePath))
          .buffer
          .asUint8List();
  // Uint8List? smallimg = resizeImage(bytes, 150, 150);

  final Completer<ui.Image> completer = Completer();

  ui.decodeImageFromList(bytes, (ui.Image img) {
    return completer.complete(img);
  });

  return completer.future;
}

const String mapStyle = '''[
  {
    "elementType": "geometry",
    "stylers": [
      { "color": "#f5f5f5" }
    ]
  },
  {
    "elementType": "labels.icon",
    "stylers": [
      { "visibility": "off" }
    ]
  },
  {
    "elementType": "labels.text.fill",
    "stylers": [
      { "color": "#616161" }
    ]
  },
  {
    "elementType": "labels.text.stroke",
    "stylers": [
      { "color": "#f5f5f5" }
    ]
  },
  {
    "featureType": "administrative.land_parcel",
    "elementType": "labels.text.fill",
    "stylers": [
      { "color": "#bdbdbd" }
    ]
  },
  {
    "featureType": "poi",
    "elementType": "geometry",
    "stylers": [
      { "color": "#eeeeee" }
    ]
  },
  {
    "featureType": "poi",
    "elementType": "labels.text.fill",
    "stylers": [
      { "color": "#757575" }
    ]
  },
  {
    "featureType": "poi.park",
    "elementType": "geometry",
    "stylers": [
      { "color": "#e5e5e5" }
    ]
  },
  {
    "featureType": "poi.park",
    "elementType": "labels.text.fill",
    "stylers": [
      { "color": "#9e9e9e" }
    ]
  },
  {
    "featureType": "road",
    "elementType": "geometry",
    "stylers": [
      { "color": "#ffffff" }
    ]
  },
  {
    "featureType": "road.arterial",
    "elementType": "labels.text.fill",
    "stylers": [
      { "color": "#757575" }
    ]
  },
  {
    "featureType": "road.highway",
    "elementType": "geometry",
    "stylers": [
      { "color": "#dadada" }
    ]
  },
  {
    "featureType": "road.highway",
    "elementType": "labels.text.fill",
    "stylers": [
      { "color": "#616161" }
    ]
  },
  {
    "featureType": "road.local",
    "elementType": "labels.text.fill",
    "stylers": [
      { "color": "#9e9e9e" }
    ]
  },
  {
    "featureType": "transit.line",
    "elementType": "geometry",
    "stylers": [
      { "color": "#e5e5e5" }
    ]
  },
  {
    "featureType": "transit.station",
    "elementType": "geometry",
    "stylers": [
      { "color": "#eeeeee" }
    ]
  },
  {
    "featureType": "water",
    "elementType": "geometry",
    "stylers": [
      { "color": "#c9c9c9" }
    ]
  },
  {
    "featureType": "water",
    "elementType": "labels.text.fill",
    "stylers": [
      { "color": "#9e9e9e" }
    ]
  }
]
''';
