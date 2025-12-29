import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:traveler/config/global.dart' show currentUser, isFirebaseAvailable;
import 'package:traveler/config/translation.dart';
import 'package:traveler/controller/auth.dart';
import 'package:traveler/models/user.dart';
import 'package:traveler/page/auth/splash_screen.dart';
import 'package:traveler/page/home/screens/bottom_nav.dart';
import 'package:traveler/page/home/screens/home_drawer.dart';
import 'package:traveler/services/api/firestoreApi.dart';
import 'package:traveler/services/authServices.dart';
import 'package:traveler/services/chatServices.dart';
import 'package:traveler/services/firestorageServices.dart';
import 'package:traveler/services/firestoreServices.dart';
import 'package:traveler/services/localServices.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  await onInit();
  runApp(const MyApp());
}

Future<void> onInit() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  
  // Initialize Firebase with error handling
  try {
    await Firebase.initializeApp();
    isFirebaseAvailable = true;
    print('✅ Firebase initialized successfully');
  } catch (e) {
    isFirebaseAvailable = false;
    print('⚠️ Firebase not available - running in design mode');
    print('📝 App will run without Firebase features');
  }
  EasyLoading.instance.indicatorType = EasyLoadingIndicatorType.circle;
  EasyLoading.instance.toastPosition = EasyLoadingToastPosition.top;
  EasyLoading.instance.dismissOnTap = false;
  EasyLoading.instance.displayDuration = const Duration(seconds: 3);
  Get.put(AuthServices());
  Get.put(FireStorageServices());
  Get.put(LocalServices());
  Get.put(FirestoreServices());
  Get.put(AuthController());
  Get.put(ChatServices());
  Get.put(NavControllerT());
  Get.put(MyDrawerController());
  Get.find<MyDrawerController>().closeDrawer();
  
  await GetStorage.init();
  
  if (isFirebaseAvailable) {
    FirestoreApi.init();
    await Get.find<AuthServices>().checkUser();
    if (currentUser.id != "") {
      try {
        currentUser =
            (await Get.find<FirestoreServices>().getUser(currentUser.id)) ??
                UserModel();
        print(currentUser.id);
      } catch (e) {
        print('Error loading user: $e');
      }
    }
    Get.put(ChatServices()).init();
  } else {
    // Initialize without Firebase
    currentUser = UserModel();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(builder: (context, orientation, screenType) {
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        builder: EasyLoading.init(),
        translations: Messages(),
        theme: ThemeData(canvasColor: Colors.white),
        locale: const Locale("en", "US"), // Default locale: German
        fallbackLocale:
            const Locale("de", "DE"), // Fallback to English if needed
        supportedLocales: const [
          Locale("en", "US"),
          Locale("de", "DE"),
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const SplashScreen(),
      );
    });
  }
}

Future<void> cleanAllUserRoutes() async {
  try {
    // Fetch all users from Firestore
    QuerySnapshot snapshot =
        await FirebaseFirestore.instance.collection('users').get();

    // Batch operation to update all users
    WriteBatch batch = FirebaseFirestore.instance.batch();

    for (var doc in snapshot.docs) {
      // Update the routes field to an empty list
      batch.update(doc.reference, {
        // "msgFriends": [],
        "followers": [],
        'following': [],
        // 'routes': [],
      });
    }

    // Commit the batch update
    await batch.commit();

    print("✅ Successfully cleaned all user routes.");
  } catch (e) {
    print("❌ Error cleaning user routes: $e");
  }
}

Future<void> deleteAllChatsForAllUsers() async {
  try {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    // Fetch all users from Firestore
    QuerySnapshot usersSnapshot = await firestore.collection('users').get();

    WriteBatch batch = firestore.batch();

    for (var userDoc in usersSnapshot.docs) {
      String userId = userDoc.id;

      // Get all chat documents inside each user's "chat" subcollection
      QuerySnapshot chatSnapshot = await firestore
          .collection('users')
          .doc(userId)
          .collection('chat')
          .get();

      for (var chatDoc in chatSnapshot.docs) {
        String chatId = chatDoc.id;

        // Delete all messages inside the chat
        QuerySnapshot messagesSnapshot = await firestore
            .collection('users')
            .doc(userId)
            .collection('chat')
            .doc(chatId)
            .collection('messages')
            .get();

        for (var messageDoc in messagesSnapshot.docs) {
          batch.delete(messageDoc.reference); // Delete each message
        }

        // Delete the chat document itself after messages are deleted
        batch.delete(chatDoc.reference);
      }
    }

    // Commit batch deletion
    await batch.commit();
    print("✅ Successfully deleted all chats and messages for all users.");
  } catch (e) {
    print("❌ Error deleting chats: $e");
  }
}
