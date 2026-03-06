import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CameraPhotoWidget extends StatefulWidget {
  final Function(File file) onPhotoCaptured;

  const CameraPhotoWidget({super.key, required this.onPhotoCaptured});

  @override
  State<CameraPhotoWidget> createState() => _CameraPhotoWidgetState();
}

class _CameraPhotoWidgetState extends State<CameraPhotoWidget> {
  final ImagePicker _picker = ImagePicker();
  File? _image;

  Future<void> _takePhoto() async {
    final XFile? photo =
        await _picker.pickImage(source: ImageSource.camera);

    if (photo != null) {
      setState(() {
        _image = File(photo.path);
      });
      widget.onPhotoCaptured(_image!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: _takePhoto,
          icon: const Icon(Icons.camera_alt),
          label: const Text("Take Photo"),
        ),
        const SizedBox(height: 10),
        if (_image != null)
          Image.file(_image!, height: 200, fit: BoxFit.cover),
      ],
    );
  }
}