import 'dart:developer';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:traveler/config/global.dart' show isFirebaseAvailable;

class FireStorageServices { 
  
  FirebaseStorage? _storage;
  
  FirebaseStorage get storage {
    try {
      _storage ??= FirebaseStorage.instance;
      return _storage!;
    } catch (e) {
      throw Exception('Firebase Storage not available: $e');
    }
  }

  Future<String> uploadDoc(String folder, File image) async {
    String link = "";
    try {
      if (!isFirebaseAvailable) {
        EasyLoading.showError("Firebase not available");
        return link;
      }
      EasyLoading.show();
      Reference ref =
          storage.ref().child("$folder/${DateTime.now().toString()}");
      UploadTask uploadTask = ref.putData(
        await image.readAsBytes(),
        SettableMetadata(contentType: 'document/pdf'),
      );
      var res = await uploadTask;
      link = await res.ref.getDownloadURL();
      EasyLoading.dismiss();
    } catch (_) {
      log(_.toString());
      EasyLoading.showError(_.toString());
    }
    return link;
  }

  Future<String> uploadVideo(String folder, File image) async {
    String link = "";
    try {
      if (!isFirebaseAvailable) {
        EasyLoading.showError("Firebase not available");
        return link;
      }
      EasyLoading.show();
      Reference ref =
          storage.ref().child("$folder/${DateTime.now().toString()}");
      UploadTask uploadTask = ref.putData(await image.readAsBytes(),
          SettableMetadata(contentType: 'video/mp4'));
      var res = await uploadTask;
      link = await res.ref.getDownloadURL();
      EasyLoading.dismiss();
    } catch (_) {
      log(_.toString());
      EasyLoading.showError(_.toString());
    }
    return link;
  }

  Future<String> uploadPic(String folder, File image) async {
    String link = "";
    try {
      if (image.path == "") return link;
      if (!isFirebaseAvailable) {
        EasyLoading.showError("Firebase not available");
        return link;
      }
      EasyLoading.show();
      Reference ref =
          storage.ref().child("$folder/${DateTime.now().toString()}");
      UploadTask uploadTask = ref.putData(
        await image.readAsBytes(),
        SettableMetadata(contentType: 'image/jpeg'),
      );
      var res = await uploadTask;
      link = await res.ref.getDownloadURL();
      EasyLoading.dismiss();
    } catch (_) {
      log(_.toString());
      EasyLoading.showError(_.toString());
    }
    return link;
  }

  Future<String> uploadFile(String folder, File image) async {
    String link = "";
    try {
      if (!isFirebaseAvailable) {
        EasyLoading.showError("Firebase not available");
        return link;
      }
      EasyLoading.show();
      Reference ref =
          storage.ref().child("$folder/${DateTime.now().toString()}");
      UploadTask uploadTask = ref.putData(await image.readAsBytes());
      var res = await uploadTask;
      link = await res.ref.getDownloadURL();
      EasyLoading.dismiss();
    } catch (_) {
      log(_.toString());
      EasyLoading.showError(_.toString());
    }
    return link;
  }

  Future<bool> deletePic(String url) async {
    try {
      if (!isFirebaseAvailable) {
        EasyLoading.showError("Firebase not available");
        return false;
      }
      EasyLoading.show();
      await storage.refFromURL(url).delete();
      EasyLoading.dismiss();
      return true;
    } catch (e) {
      EasyLoading.showError("${"Error deleting db from cloud:".tr} $e");
      return false;
    }
  }

}
