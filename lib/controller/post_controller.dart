import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:socail_media/config/constant.dart';
import 'package:socail_media/model/post_model.dart';

class PostController extends GetxController {
  final ImagePicker _picker = ImagePicker();

  final Rx<File?> pickedFile = Rx<File?>(null);
  final RxBool imageError = false.obs;
  final RxBool isUploading = false.obs;

  File? get image => pickedFile.value;

  Future<void> pickImage(ImageSource source) async {
    final XFile? picked = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (picked != null) {
      pickedFile.value = File(picked.path);
      imageError.value = false;
    }
  }

  bool validateImage() {
    imageError.value = pickedFile.value == null;
    return !imageError.value;
  }

  void clearFile() {
    pickedFile.value = null;
    imageError.value = false;
  }

  Future<String> _uploadToStorage(File image) async {
    final cloudinary = CloudinaryPublic('dw0yp7muh', 'Cloudinary');

    CloudinaryResponse res = await cloudinary.uploadFile(
      CloudinaryFile.fromFile(image.path),
    );

    return res.secureUrl;
  }

  Future<void> uploadPost(String caption, File image) async {
    final currentUser = firebaseAuth.currentUser!.uid;

    try {
      isUploading.value = true;

      final String uid = currentUser;
      final DocumentSnapshot userDoc = await firebaseStore
          .collection('users')
          .doc(uid)
          .get();

      final userData = userDoc.data() as Map<String, dynamic>;
      final String postId = firebaseStore.collection('posts').doc().id;
      final String downloadUrl = await _uploadToStorage(image);

      final post = PostModel(
        username: userData['name'] ?? '',
        uid: uid,
        id: postId,
        likes: [],
        commentCount: 0,
        shareCount: 0,
        caption: caption.trim(),
        imageURL: downloadUrl,
        profilePhoto: userData['profilePhoto'] ?? '',
        thumbnail: downloadUrl,
      );
      await firebaseStore.collection('posts').doc(postId).set({
        ...post.toJson(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      clearFile();
      Get.snackbar('Success', 'Post uploaded successfully');
    } catch (e) {
      Get.snackbar('Upload Failed', e.toString());
    } finally {
      isUploading.value = false;
    }
  }
}
