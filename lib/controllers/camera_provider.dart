// lib/controllers/camera_controller.dart
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:glitch_video_editor/components/nav_push.dart';
import 'package:glitch_video_editor/view/editor/editor_screen.dart';
import 'package:photo_manager/photo_manager.dart';

class CameraProvider with ChangeNotifier {
  List<CameraDescription> _cameras = [];
  CameraController? _controller;
  bool _isInitialized = false;
  bool _isRecording = false;
  int _secondsRecorded = 0;
  String? _errorMessage;
  String? _recordedVideoPath;
  CameraDescription? _currentCamera;

  // Getters
  CameraController? get cameraController => _controller;
  bool get isInitialized => _isInitialized;
  bool get isRecording => _isRecording;
  int get secondsRecorded => _secondsRecorded;
  String? get errorMessage => _errorMessage;
  String? get recordedVideoPath => _recordedVideoPath;

  Future<void> initializeCamera() async {
    try {
      _errorMessage = null;
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        _errorMessage = 'No cameras available.';
        notifyListeners();
        return;
      }

      _currentCamera = _cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back,
        orElse: () => _cameras.first,
      );

      _controller = CameraController(_currentCamera!, ResolutionPreset.high, enableAudio: true);

      await _controller!.initialize();
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error initializing camera: $e';
      debugPrint('CameraController Error: $e');
      notifyListeners();
    }
  }

  Future<void> toggleRecording(BuildContext context) async {
    if (!_isInitialized || _controller == null) return;

    try {
      if (_isRecording) {
        // Stop recording
        final XFile video = await _controller!.stopVideoRecording();
        _recordedVideoPath = video.path;
        _isRecording = false;
        _secondsRecorded = 0;
        // Save to gallery
        await _saveVideoToGallery(video.path);
        // Navigate to EditingVideoScreen
        navPush(context, EditingVideoScreen(selectedFiles: [File(video.path)], selectedVideos: []));
        notifyListeners();
      } else {
        // Start recording
        await _controller!.prepareForVideoRecording();
        await _controller!.startVideoRecording();
        _isRecording = true;
        _startTimer();
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = 'Error recording video: $e';
      debugPrint('CameraController Error: $e');
      notifyListeners();
    }
  }

  Future<void> switchCamera() async {
    if (!_isInitialized || _cameras.length < 2) return;

    try {
      final currentIndex = _cameras.indexOf(_currentCamera!);
      final nextIndex = (currentIndex + 1) % _cameras.length;
      _currentCamera = _cameras[nextIndex];

      await _controller?.dispose();
      _controller = CameraController(_currentCamera!, ResolutionPreset.high, enableAudio: true);

      await _controller!.initialize();
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error switching camera: $e';
      debugPrint('CameraController Error: $e');
      notifyListeners();
    }
  }

  Future<void> toggleFlash() async {
    if (!_isInitialized || _controller == null) return;

    try {
      final currentFlashMode = _controller!.value.flashMode;
      await _controller!.setFlashMode(currentFlashMode == FlashMode.off ? FlashMode.torch : FlashMode.off);
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error toggling flash: $e';
      debugPrint('CameraController Error: $e');
      notifyListeners();
    }
  }

  void _startTimer() {
    Future.doWhile(() async {
      if (!_isRecording) return false;
      await Future.delayed(const Duration(seconds: 1));
      _secondsRecorded++;
      notifyListeners();
      return _isRecording;
    });
  }

  Future<void> _saveVideoToGallery(String videoPath) async {
    try {
      final file = File(videoPath);
      await PhotoManager.editor.saveVideo(file, title: 'recorded_video_${DateTime.now().millisecondsSinceEpoch}.mp4');
    } catch (e) {
      _errorMessage = 'Error saving video to gallery: $e';
      debugPrint('CameraController Error: $e');
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}
