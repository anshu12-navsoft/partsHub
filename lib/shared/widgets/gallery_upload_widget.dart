import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class GalleryUploadWidget extends StatelessWidget {
  final Function(File file, String type) onFileSelected;

  const GalleryUploadWidget({super.key, required this.onFileSelected});

  Future<void> _pickImage(BuildContext context) async {
    final picker = ImagePicker();
    final XFile? image =
        await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      onFileSelected(File(image.path), "image");
    }
  }

  Future<void> _pickVideo(BuildContext context) async {
    final picker = ImagePicker();
    final XFile? video =
        await picker.pickVideo(source: ImageSource.gallery);

    if (video != null) {
      onFileSelected(File(video.path), "video");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: () => _pickImage(context),
          icon: const Icon(Icons.photo),
          label: const Text("Upload Image"),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: () => _pickVideo(context),
          icon: const Icon(Icons.video_library),
          label: const Text("Upload Video"),
        ),
      ],
    );
  }
}