import 'package:flutter/material.dart';

import '../models/photo.dart';
import '../services/api_service.dart';

/// PhotoProvider is created per eventId (not global).
/// It handles loading photos and toggling likes with optimistic update.
class PhotoProvider with ChangeNotifier {
  final ApiService api;
  final String eventId;

  List<Photo> _photos = [];
  bool _loading = false;
  String? _error;

  PhotoProvider({required this.api, required this.eventId});

  List<Photo> get photos => _photos;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> fetchPhotos() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _photos = await api.fetchPhotos(eventId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Toggle like with optimistic update:
  /// 1) flip locally -> notify UI
  /// 2) call API to persist
  /// 3) on failure, flip back and set error
  Future<void> toggleLike(String photoId) async {
    final idx = _photos.indexWhere((p) => p.id == photoId);
    if (idx == -1) return;
    final photo = _photos[idx];

    // optimistic
    _photos[idx].isLiked = !_photos[idx].isLiked;
    notifyListeners();

    try {
      await api.updatePhoto(photo);
    } catch (e) {
      // rollback on error
      _photos[idx].isLiked = !_photos[idx].isLiked;
      _error = 'Failed to update like: $e';
      notifyListeners();
    }
  }
}
