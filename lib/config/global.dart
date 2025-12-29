import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:traveler/models/user.dart';

UserModel currentUser = UserModel();
bool isFirebaseAvailable = false; // Flag to track Firebase availability
Map<String, dynamic>? filters;
List<UserModel> users = [];
int calculateAge(DateTime birthDate) {
  DateTime today = DateTime.now();
  int age = today.year - birthDate.year;

  if (today.month < birthDate.month ||
      (today.month == birthDate.month && today.day < birthDate.day)) {
    age--; // If the birthday hasn’t occurred this year yet
  }
  return age;
}

String appLanguage = 'en';

Future<void> markNotificationsAsRead(int type) async {
  if (!isFirebaseAvailable) return;
  try {
    // Reference to the notifications collection
    var querySnapshot = await FirebaseFirestore.instance
        .collection('notifications')
        .where('receiverId', isEqualTo: currentUser.id)
        .where('read', isEqualTo: false)
        .get();

    // Batch write to update all documents at once
    WriteBatch batch = FirebaseFirestore.instance.batch();

    for (var doc in querySnapshot.docs) {
      batch.update(doc.reference, {'read': true});
    }

    await batch.commit();
    print("All unread notifications marked as read.");
  } catch (e) {
    print("Error updating notifications: $e");
  }
}
