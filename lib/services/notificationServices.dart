// import 'dart:convert';
// import 'dart:developer';
// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:dio/dio.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_app_badger/flutter_app_badger.dart';
// import 'package:get/get_utils/src/platform/platform.dart';

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   FlutterAppBadger.updateBadgeCount(1);
//   print("_firebaseMessagingBackgroundHandler");
// }

// class NotificationServices {
//   onInit() async {
//     AwesomeNotifications().initialize(null, [
//       NotificationChannel(
//           channelKey: 'pawwalk',
//           channelName: 'Message Notification',
//           channelDescription: 'On the user message')
//     ]);

//     await FirebaseMessaging.instance
//         .setForegroundNotificationPresentationOptions(
//             alert: true, badge: true, sound: true);

//     NotificationSettings? settings;
//     if (GetPlatform.isIOS) {
//       settings =
//           await FirebaseMessaging.instance.requestPermission(sound: true);
//     }

//     if (settings == null ||
//         settings.authorizationStatus == AuthorizationStatus.authorized) {
//       AwesomeNotifications().isNotificationAllowed().then((isAllowed) async {
//         if (!isAllowed) {
//           if (await AwesomeNotifications()
//               .requestPermissionToSendNotifications(permissions: [
//             NotificationPermission.Sound,
//           ])) {
//             backgroundhandler();
//           }
//         } else {
//           backgroundhandler();
//         }
//       });
//     } else {
//       log('User declined or has not accepted permission');
//     }
//   }

//   backgroundhandler() {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       FlutterAppBadger.updateBadgeCount(1);
//       print("onMessage");
//     });
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       FlutterAppBadger.removeBadge();
//       print("onMessageOpenedApp");
//     });
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//   }

//   Future<String> getToken() async {
//     try {
//       String? token = await FirebaseMessaging.instance.getToken();
//       return token ?? "";
//     } catch (_) {
//       return "";
//     }
//   }

//   subscribeToTopic(topic) async {
//     await FirebaseMessaging.instance.subscribeToTopic(topic);
//   }

//   unSubscribeToTopic(topic) async {
//     await FirebaseMessaging.instance.unsubscribeFromTopic(topic);
//   }

//   sendNotificationsDeviceId(
//       String fcm, String title, String body, Map json) async {
//     try {
//       await Dio().post('https://fcm.googleapis.com/fcm/send',
//           options: Options(headers: {
//             'Content-Type': 'application/json',
//             'Authorization':
//                 'key=AAAAm_BtKYc:APA91bFfBdav3oX2XX58cgvGMZD-NFQmyLvW52BQ3MUMvhFjSPxubLOUoscYNn3r4OGgHwjeJGnyL13NGLzAi7r2HgDkePXs21_K8UFE74byGLbSkITW8qHuaMWbT613IUyMgeYzBDPW'
//           }),
//           data: {
//             "to": fcm,
//             "notification": {'body': body, 'title': title, 'sound': 'default'},
//             "data": json,
//             "apns": {
//               "payload": {
//                 "aps": {"badge": 1},
//                 "messageID": "testing"
//               }
//             },
//           });
//     } on DioError {
//       print('error');
//     }
//   }

//   static sendNotificationsTopic(topic, title, body, json) async {
//     try {
//       await Dio().post('https://fcm.googleapis.com/fcm/send',
//           options: Options(headers: {
//             'Content-Type': 'application/json',
//             'Authorization':
//                 'key=AAAAm_BtKYc:APA91bFfBdav3oX2XX58cgvGMZD-NFQmyLvW52BQ3MUMvhFjSPxubLOUoscYNn3r4OGgHwjeJGnyL13NGLzAi7r2HgDkePXs21_K8UFE74byGLbSkITW8qHuaMWbT613IUyMgeYzBDPW'
//           }),
//           data: {
//             'to': '/topics/$topic',
//             "notification": {'body': body, 'title': title},
//             "data": json,
//             "apns": {
//               "payload": {
//                 "aps": {"badge": 1},
//                 "messageID": "testing"
//               }
//             },
//           });
//     } on DioError {
//       print('error');
//     }
//   }

//   // Get.find<NotificationServices>().scheduledNotification(
//   //     resName,
//   //     DateTime.tuesday,
//   //     "What's Up this week?",
//   //     "$resName has an event and special offer announcement. Brought to you by Nightly App because you follow $resName.");
//   scheduledNotification(
//       String notificationId, DateTime time, String title, String body) async {
//     int id = utf8
//         .encode(notificationId)
//         .fold(0, (previous, current) => previous + current);
//     print("set notification: $id");
//     await AwesomeNotifications().createNotification(
//         content: NotificationContent(
//             id: id, channelKey: 'cargorent', title: title, body: body),
//         schedule: NotificationCalendar(
//             year: time.year,
//             month: time.month,
//             day: time.day,
//             hour: time.hour,
//             minute: time.minute,
//             second: time.second,
//             allowWhileIdle: true));
//   }
// }


// // {
// //     "notification": {
// //         "body": "This is an FCM notification message!",
// //         "title": "FCM Message",
// //         "sound": "alert.aiff"
// //     },
// //     "priority": "high",
// //     "data": {
// //         "click_action": "FLUTTER_NOTIFICATION_CLICK",
// //         "id": "1",
// //         "status": "done"
// //     },
// //     "apns": {
// //         "payload": {
// //             "aps": {
// //                 "badge": 9
// //             },
// //             "messageID" : "ABCDEFGHIJ"
// //         }
// //     },
// //     "to": "<the token you want to push to>"
// // }