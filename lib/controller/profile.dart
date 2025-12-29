import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:traveler/config/global.dart';

class ProfileController extends GetxController {
  Future<String> uploadPic(File image) async {
    String link = "";
    try {
      Reference ref = FirebaseStorage.instance
          .ref()
          .child("travel/${currentUser.id}/${DateTime.now()}");
      UploadTask uploadTask = ref.putFile(image);
      TaskSnapshot taskSnapshot = await uploadTask;

      // Check if the upload was successful before getting the download URL
      if (taskSnapshot.state == TaskState.success) {
        link = await taskSnapshot.ref.getDownloadURL();
      } else {
        // Handle the case when the upload was not successful
        print("Upload failed: ${taskSnapshot.state}");
      }
    } catch (error) {
      // Handle specific error types or print the general error message
      print("Error uploading image: $error");
    }
    return link;
  }

  Future<void> saveImagesToModel() async {
    for (File? image in selectedImages) {
      if (image != null) {
        String imageUrl = await uploadPic(image);
        if (imageUrl.isNotEmpty) {
          currentUser.images.add(imageUrl);
        }
      }
    }
  }

  List<File?> selectedImages = List.filled(3, null);

Future<void> getGalleryImagesAndFillBoxes(StateSetter setState1) async {
  try {
    final ImagePicker picker = ImagePicker();
    List<XFile>? images = await picker.pickMultiImage();
    if (images.isNotEmpty) {
      List<String> newImages = [];
      for (XFile imageFile in images) {
        File image = File(imageFile.path);
        if (image.existsSync()) {
          String imageUrl = await uploadPic(image);
          if (imageUrl.isNotEmpty) {
            newImages.add(imageUrl);
          }
        }
      }

      if (newImages.isNotEmpty) {
        currentUser.images.addAll(newImages);
        update(); 
        setState1(() {}); // ✅ Force UI update
      }
    }
  } catch (e) {
    print("An error occurred: $e");
  }
}
  void deleteImage(int index) {
    if (index >= 0 && index < selectedImages.length) {
      List<File?> updatedImages = List.from(selectedImages);
      updatedImages[index] = null;

      selectedImages = updatedImages;
      update();
    }
  }

void deleteImageFromModel(int index, StateSetter setState1) {
  if (currentUser.images.isNotEmpty && index >= 0 && index < currentUser.images.length) {
    currentUser.images.removeAt(index);
    update();
    setState1(() {}); // ✅ Force UI update
  }
}
}
