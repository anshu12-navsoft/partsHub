import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class VideoRecordWidget extends StatefulWidget {
  final Function(File file) onVideoRecorded;

  const VideoRecordWidget({super.key, required this.onVideoRecorded});

  @override
  State<VideoRecordWidget> createState() => _VideoRecordWidgetState();
}

class _VideoRecordWidgetState extends State<VideoRecordWidget> {
  final ImagePicker _picker = ImagePicker();
  File? _video;
  VideoPlayerController? _controller;

  Future<void> _recordVideo() async {
    final XFile? video =
        await _picker.pickVideo(source: ImageSource.camera);

    if (video != null) {
      _video = File(video.path);
      _controller = VideoPlayerController.file(_video!)
        ..initialize().then((_) {
          setState(() {});
          _controller?.play();
        });

      widget.onVideoRecorded(_video!);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: _recordVideo,
          icon: const Icon(Icons.videocam),
          label: const Text("Record Video"),
        ),
        const SizedBox(height: 10),
        if (_controller != null &&
            _controller!.value.isInitialized)
          AspectRatio(
            aspectRatio: _controller!.value.aspectRatio,
            child: VideoPlayer(_controller!),
          ),
      ],
    );
  }
}