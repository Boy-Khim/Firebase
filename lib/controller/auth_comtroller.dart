import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:socail_media/config/app_route.dart';
import 'package:socail_media/config/constant.dart';
import 'package:socail_media/model/user_model.dart' as model;
import 'package:cloudinary_public/cloudinary_public.dart';

class AuthController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  File? image; // ✅ renamed from selectedImage (used everywhere else)
  bool imageError = false; // ✅ was missing
  var isLoading = false;
  final Rx<User?> _user = Rx<User?>(null);
  User? get user => _user.value;
  @override
  void onInit() {
    super.onInit();
    _user.value = firebaseAuth.currentUser;
    _user.bindStream(firebaseAuth.authStateChanges());
    ever(_user, _setInitialScreen);
  }

  void _setInitialScreen(User? user) {
    // Delay navigation until the widget tree is fully ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (user == null) {
        Get.offAllNamed(AppRoute.sigin);
      } else {
        Get.offAllNamed(AppRoute.home);
      }
    });
  }
  // ================= PICK IMAGE =================

  Future<void> pickImage(ImageSource source) async {
    // ✅ accepts source (gallery or camera)
    final XFile? picked = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );
    if (picked != null) {
      image = File(picked.path);
      imageError = false; // ✅ clear error on pick
      update();
    } else {
      print("No image selected.");
    }
  }

  // ================= VALIDATE =================

  void validateImage() {
    imageError = image == null;
    update();
  }

  // ================= CLEAR =================

  void clearImage() {
    image = null;
    imageError = false;
    update();
  }

  Future<String> _uploadToStorage(File image, String uid) async {
    final cloudinary = CloudinaryPublic('dw0yp7muh', 'Cloudinary');

    CloudinaryResponse res = await cloudinary.uploadFile(
      CloudinaryFile.fromFile(image.path, publicId: uid),
    );

    return res.secureUrl;
  }

  Future<void> signupUser(
    String username,
    String email,
    String password,
    File? image,
  ) async {
    try {
      if (username.isEmpty ||
          email.isEmpty ||
          password.isEmpty ||
          image == null) {
        Get.snackbar('Error Creating Account', 'Please enter all the fields');
        return;
      }

      isLoading = true;
      update();

      // 1. Create auth user
      UserCredential cred = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 2. Force token refresh so Storage rules see the new auth
      await cred.user!.getIdToken(true);

      // 3. Upload image
      String downloadUrl = await _uploadToStorage(image, cred.user!.uid);

      // 4. Save to Firestore
      model.User user = model.User(
        name: username,
        email: email,
        uid: cred.user!.uid,
        image: downloadUrl,
      );

      await firebaseStore
          .collection('users')
          .doc(cred.user!.uid)
          .set(user.toJson());

      Get.snackbar('Success', 'Account created!');
      Get.offAllNamed(AppRoute.sigin);
    } catch (e) {
      print("SIGNUP ERROR: $e");
      Get.snackbar('Error Creating Account', e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> signInUser(String email, String password) async {
    try {
      isLoading = true;

      await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      Get.offAllNamed(AppRoute.home);
    } catch (e) {
      Get.snackbar('Login Failed', e.toString());
    } finally {
      isLoading = false;
    }
  }
}
