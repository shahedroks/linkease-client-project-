import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart' as cry;
import 'package:firebase_auth/firebase_auth.dart';

import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:traveler/config/global.dart';
import 'package:traveler/models/user.dart';

import 'firestoreServices.dart';
import 'localServices.dart';

class AuthServices {
  FirebaseAuth? _auth;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  // final FacebookAuth _facebookAuth = FacebookAuth.instance;

  FirebaseAuth get auth {
    try {
      _auth ??= FirebaseAuth.instance;
      return _auth!;
    } catch (e) {
      throw Exception('Firebase Auth not available: $e');
    }
  }

  Future<String> emailSignIn(String email, password) async {
    try {
      UserCredential fbUser = await auth.signInWithEmailAndPassword(
          email: email, password: password);
      if (fbUser.user != null) {
        currentUser.id = fbUser.user?.uid ?? "";
        return "";
      }
      return "error";
    } on FirebaseAuthException catch (error) {
      try {
        await auth.signOut();
      } catch (_) {}
      return error.message ?? error.code;
    } catch (e) {
      return "Firebase not available";
    }
  }

  Future<void> deleteAccount(uId) async {
    try {
      User? user = auth.currentUser;
      if (user != null) await user.delete();
      await logOut();
      await Get.find<FirestoreServices>().deleteUser(uId);
    } catch (e) {
      print('Error deleting account: $e');
    }
  }

  // phoneNumberVerification(String phoneNumber) {
  //   if (phoneNumber.isEmpty) {
  //     EasyLoading.showInfo("Phone Number Cannot Be Empty");
  //     return;
  //   }
  //   EasyLoading.show();
  //   _auth.verifyPhoneNumber(
  //       phoneNumber: phoneNumber,
  //       verificationCompleted: (PhoneAuthCredential credential) {
  //         _auth.signInWithCredential(credential).then((result) {
  //          Get.offAll(BottomNavUser());
  //         }).catchError((e) {
  //           print(e);
  //         });
  //         EasyLoading.dismiss();
  //       },
  //       verificationFailed: (e) {
  //         EasyLoading.dismiss();
  //         Get.snackbar("Failed", e.toString());
  //       },
  //       codeSent: ((verificationId, forceResendingToken) {
  //         Get.to(OTPPage(
  //           requireVerificationId: verificationId,
  //         ));
  //         EasyLoading.dismiss();
  //       }),
  //       codeAutoRetrievalTimeout: (e) {
  //         Get.snackbar("TimeOut", e.toString());
  //         EasyLoading.dismiss();
  //       });
  // }

  // Future<bool> verifyNumberAndLogin(String code, String verificationId) async {
  //   EasyLoading.show();
  //   final credential = PhoneAuthProvider.credential(
  //       smsCode: code, verificationId: verificationId);
  //   try {
  //     // await _auth.signInWithCredential(credential);
  //     await Get.find<AuthController>().registerUserOO0();
  //     EasyLoading.dismiss();
  //     Get.offAll(UploadPicture());

  //     return true;
  //   } catch (e) {
  //     EasyLoading.dismiss();
  //     Get.snackbar("Error", e.toString());
  //     return false;
  //   }
  // }
  // phoneNumberVerification(String phoneNumber) {
  //   if (phoneNumber.isEmpty) {
  //     EasyLoading.showInfo("Phone Number Cannot Be Empty");
  //     return;
  //   }
  //   EasyLoading.show();
  //   _auth.verifyPhoneNumber(
  //       phoneNumber: phoneNumber,
  //       verificationCompleted: (PhoneAuthCredential credential) {
  //         _auth.signInWithCredential(credential).then((result) {
  //           Get.to(const HomeDrawerUser());
  //         }).catchError((e) {
  //           print(e);
  //         });

  //         EasyLoading.dismiss();
  //       },
  //       verificationFailed: (e) {
  //         EasyLoading.dismiss();
  //         Get.snackbar("Failed", e.toString());
  //       },
  //       codeSent: ((verificationId, forceResendingToken) {
  //         Get.to(OTP(
  //           requireVerificationId: verificationId,
  //         ));
  //         EasyLoading.dismiss();
  //       }),
  //       codeAutoRetrievalTimeout: (e) {
  //         Get.snackbar("TimeOut", e.toString());
  //         EasyLoading.dismiss();
  //       });
  // }

  // Future<bool> verifyNumberAndLogin(String code, String verificationId) async {
  //   EasyLoading.show();
  //   final credential = PhoneAuthProvider.credential(
  //       smsCode: code, verificationId: verificationId);
  //   try {
  //     // await _auth.signInWithCredential(credential);
  //     await Get.find<AuthController>().registerUserOO();
  //     EasyLoading.dismiss();

  //     Get.offAll(const HomeDrawerUser());
  //     return true;
  //   } catch (e) {
  //     EasyLoading.dismiss();
  //     Get.snackbar("Error", e.toString());
  //     return false;
  //   }
  // }

  // Future<bool> fbLogin(context) async {
  //   try {
  //     LoginResult facebookLoginResult =
  //         await _facebookAuth.login(permissions: ["public_profile", "email"]);
  //     if (facebookLoginResult.status == LoginStatus.success) {
  //       String token = facebookLoginResult.accessToken!.token;
  //       AuthCredential authCredential = FacebookAuthProvider.credential(token);
  //       User? user = (await _auth.signInWithCredential(authCredential)).user;
  //       if (user == null) {
  //         return false;
  //       } else {
  //         currentUser.id = user.uid;
  //         currentUser.email = user.email ?? "";
  //         currentUser.profileImg = user.photoURL ?? "";
  //         currentUser.loginType = "facebook";
  //         await Get.find<FirestoreServices>().registerUser();
  //         return true;
  //       }
  //     } else if (facebookLoginResult.status == LoginStatus.cancelled) {
  //       return false;
  //     } else if (facebookLoginResult.status == LoginStatus.failed) {
  //       return false;
  //     }
  //   } on FirebaseAuthException {
  //     return false;
  //   }
  //   return false;
  // }

  checkUser() async {
    try {
      currentUser.id = auth.currentUser?.uid ?? "";
    } catch (e) {
      currentUser.id = "";
    }
  }

  Future<String> emailSignUp() async {
    try {
      UserCredential fbUser = await auth.createUserWithEmailAndPassword(
          email: currentUser.email, password: currentUser.initialPassword);
      if (fbUser.user != null) {
        currentUser.id = fbUser.user!.uid;
        return "";
      }
      return "error";
    } on FirebaseAuthException catch (error) {
      return error.code;
    } catch (e) {
      return "Firebase not available";
    }
  }

  Future<bool> checkEmailVarification() async {
    try {
      await auth.currentUser!.reload();
      return auth.currentUser!.emailVerified;
    } catch (e) {
      return false;
    }
  }

  Future<bool> sendEmailVarification() async {
    try {
      await auth.currentUser!.sendEmailVerification();
      print("Check your Email");
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<String> forgetPassword(String mail) async {
    try {
      await auth.sendPasswordResetEmail(email: mail);
      return "";
    } on FirebaseAuthException catch (error) {
      return error.message ?? error.code;
    } catch (e) {
      return "Firebase not available";
    }
  }

  Future<bool> googleLogin(context) async {
    try {
      GoogleSignInAccount? googleSignInAccount = await _googleSignIn.signIn();
      if (googleSignInAccount != null) {
        GoogleSignInAuthentication googleSignInAuthentication =
            await googleSignInAccount.authentication;
        AuthCredential authCredential = GoogleAuthProvider.credential(
            accessToken: googleSignInAuthentication.accessToken,
            idToken: googleSignInAuthentication.idToken);
        User? user = (await auth.signInWithCredential(authCredential)).user;
        if (user == null) {
          return false;
        } else if (user.uid == "") {
          return false;
        } else {
          UserModel? userModel =
              await Get.find<FirestoreServices>().getUser(user.uid);
          if (userModel == null) {
            currentUser.name =
                googleSignInAccount.displayName?.capitalize ?? "";
            currentUser.loginType = "google";
            // currentUser.userRole = userType;

            currentUser.email = googleSignInAccount.email;
            currentUser.profileImage = googleSignInAccount.photoUrl ?? "";
            currentUser.id = user.uid;

            // await Get.find<FirestoreServices>().updateUser(currentUser);
            return true;
          } else {
            currentUser = userModel;
            return true;
          }
        }
      } else {
        return false;
      }
    } catch (_) {
      print(_.toString());
    }
    return false;
  }

  // Future<bool> appleLogin() async {
  //   try {
  //     final rawNonce = generateNonce();
  //     final nonce = sha256ofString(rawNonce);
  //     AuthorizationCredentialAppleID appleCredential =
  //         await SignInWithApple.getAppleIDCredential(scopes: [
  //       AppleIDAuthorizationScopes.email,
  //       AppleIDAuthorizationScopes.fullName
  //     ], nonce: nonce);
  //     OAuthCredential authCredential = OAuthProvider("apple.com").credential(
  //         idToken: appleCredential.identityToken, rawNonce: rawNonce);
  //     User? user =
  //         (await FirebaseAuth.instance.signInWithCredential(authCredential))
  //             .user;
  //     if (user == null) {
  //       return false;
  //     } else {
  //       currentUser.email = '${appleCredential.email}';
  //       currentUser.id = user.uid;
  //       currentUser.loginType = "apple";
  //       return true;
  //     }
  //   } catch (_) {}
  //   return false;
  // }

  Future<void> logOut() async {
    // Get.find<MyDrawerController>().closeDrawer();
    // Get.find<MyDrawerController1>().closeDrawer();
    try {
      await auth.signOut();
    } catch (e) {
      print('Error signing out: $e');
    }
    currentUser = UserModel();
    try {
      await _googleSignIn.signOut();
    } catch (e) {
      print(e);
    }
    try {
      await Get.find<LocalServices>().clear();
    } catch (e) {
      print(e);
    }
  }

  String generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)])
        .join();
  }

  String sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = cry.sha256.convert(bytes);
    return digest.toString();
  }
}
