// lib/providers/video_provider.dart
import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';

class VideoProvider with ChangeNotifier {
  List<AssetEntity> _videos = [];
  final Set<AssetEntity> _selectedVideos = {};
  bool _isLoading = false;
  String? _errorMessage;

  List<AssetEntity> get videos => _videos;
  Set<AssetEntity> get selectedVideos => _selectedVideos;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchVideos() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Request permissions
      final PermissionState ps = await PhotoManager.requestPermissionExtend();
      if (ps.isAuth || ps.hasAccess) {
        // Fetch videos from gallery
        final List<AssetPathEntity> paths = await PhotoManager.getAssetPathList(
          type: RequestType.video,
          filterOption: FilterOptionGroup(
            videoOption: const FilterOption(needTitle: true, sizeConstraint: SizeConstraint(ignoreSize: true)),
          ),
        );
        if (paths.isNotEmpty) {
          _videos = await paths[0].getAssetListRange(start: 0, end: 1000);
        } else {
          _videos = [];
          _errorMessage = 'No video albums found.';
        }
      } else {
        _errorMessage = 'Permission denied to access gallery.';
      }
    } catch (e) {
      _errorMessage = 'Error fetching videos: $e';
      print(_errorMessage!);
      _videos = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  void toggleVideoSelection(AssetEntity video) {
    if (_selectedVideos.contains(video)) {
      _selectedVideos.remove(video);
    } else {
      _selectedVideos.add(video);
    }
    notifyListeners();
  }

  void clearSelection() {
    _selectedVideos.clear();
    notifyListeners();
  }
}
