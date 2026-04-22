import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:socail_media/config/theme.color.dart';
import 'package:socail_media/controller/post_controller.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final PostController controller = Get.put(PostController());
  final TextEditingController captionController = TextEditingController();

  void showOptionsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => SimpleDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          'Add photo',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        children: [
          SimpleDialogOption(
            onPressed: () {
              Get.back();
              controller.pickImage(ImageSource.gallery);
            },
            child: const Row(
              children: [
                CircleAvatar(
                  backgroundColor: Color(0xFFE8F5E9),
                  child: Icon(Icons.image_outlined, color: AppColors.secondary),
                ),
                SizedBox(width: 12),
                Text('Choose from gallery', style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
          SimpleDialogOption(
            onPressed: () {
              Get.back();
              controller.pickImage(ImageSource.camera);
            },
            child: const Row(
              children: [
                CircleAvatar(
                  backgroundColor: Color(0xFFE8F5E9),
                  child: Icon(
                    Icons.camera_alt_outlined,
                    color: AppColors.secondary,
                  ),
                ),
                SizedBox(width: 12),
                Text('Take a new photo', style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void handlePost() {
    if (!controller.validateImage()) {
      Get.snackbar("Error", "Please select an image");
      return;
    }

    final caption = captionController.text.trim();

    if (caption.isEmpty) {
      Get.snackbar("Error", "Caption is required");
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F1),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        title: const Text(
          'Create Post',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          Obx(() {
            final uploading = controller.isUploading.value;

            return Padding(
              padding: const EdgeInsets.only(right: 16),
              child: TextButton(
                onPressed: uploading ? null : handlePost,
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: uploading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : const Text(
                        'Post',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
              ),
            );
          }),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                  ),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Share your next moment',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Pick a strong photo and add a caption.',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // IMAGE PICKER
              GestureDetector(
                onTap: () => showOptionsDialog(context),
                child: Obx(() {
                  final file = controller.pickedFile.value;
                  final hasImage = file != null;

                  return Container(
                    height: 270,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: hasImage
                            ? AppColors.secondary
                            : Colors.green.shade100,
                        width: 1.4,
                      ),
                    ),
                    child: hasImage
                        ? Stack(
                            fit: StackFit.expand,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(28),
                                child: Image.file(file, fit: BoxFit.cover),
                              ),
                              Positioned(
                                right: 14,
                                top: 14,
                                child: InkWell(
                                  onTap: controller.clearFile,
                                  child: const CircleAvatar(
                                    backgroundColor: Colors.black54,
                                    child: Icon(
                                      Icons.close,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : const Center(child: Text("Tap to upload image")),
                  );
                }),
              ),

              const SizedBox(height: 20),

              // CAPTION
              _buildInputCard(
                title: 'Caption',
                hint: 'Write something...',
                icon: Icons.edit_outlined,
                controller: captionController,
                maxLines: 4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputCard({
    required String title,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.secondary),
              const SizedBox(width: 10),
              Text(title),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: const Color(0xFFF7FAF5),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
