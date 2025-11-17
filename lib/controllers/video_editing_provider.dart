// lib/controllers/video_editing_controller.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:video_player/video_player.dart';

class VideoEditingProvider with ChangeNotifier {
  VideoPlayerController? _videoController;
  AssetEntity? _currentVideo;
  bool _isPlaying = false;
  double _currentPosition = 0.0;
  String? _errorMessage;

  VideoPlayerController? get videoController => _videoController;
  bool get isPlaying => _isPlaying;
  double get currentPosition => _currentPosition;
  String? get errorMessage => _errorMessage;

  Future<void> initializeVideo(AssetEntity video) async {
    try {
      _errorMessage = null;
      _currentVideo = video;

      // Get the video file from AssetEntity
      final file = await video.file;
      if (file == null) {
        _errorMessage = 'Failed to load video file.';
        notifyListeners();
        return;
      }

      // Initialize video player
      _videoController?.dispose();
      _videoController = VideoPlayerController.file(file)
        ..initialize()
            .then((_) {
              notifyListeners();
            })
            .catchError((e) {
              _errorMessage = 'Error initializing video: $e';
              notifyListeners();
            });

      _videoController?.addListener(() {
        if (_videoController!.value.isPlaying != _isPlaying) {
          _isPlaying = _videoController!.value.isPlaying;
          notifyListeners();
        }
        if (_videoController!.value.position.inSeconds.toDouble() != _currentPosition) {
          _currentPosition = _videoController!.value.position.inSeconds.toDouble();
          notifyListeners();
        }
      });
    } catch (e) {
      _errorMessage = 'Error loading video: $e';
      notifyListeners();
    }
  }

  void togglePlayPause() {
    if (_videoController == null) return;
    if (_isPlaying) {
      _videoController!.pause();
    } else {
      _videoController!.play();
    }
    _isPlaying = !_isPlaying;
    notifyListeners();
  }

  void seekTo(double value) {
    if (_videoController == null) return;
    final duration = _videoController!.value.duration.inSeconds.toDouble();
    _videoController!.seekTo(Duration(seconds: (value * duration).toInt()));
    _currentPosition = value * duration;
    notifyListeners();
  }

  Future<String?> getThumbnailPath(AssetEntity video) async {
    final thumbnailData = await video.thumbnailDataWithSize(const ThumbnailSize(200, 200));
    if (thumbnailData != null) {
      final tempDir = Directory.systemTemp;
      final tempFile = File('${tempDir.path}/thumbnail_${video.id}.jpg');
      await tempFile.writeAsBytes(thumbnailData);
      return tempFile.path;
    }
    return null;
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }
}
