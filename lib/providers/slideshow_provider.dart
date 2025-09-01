import 'package:flutter/material.dart';

/// Slideshow provider keeps currentIndex + play/pause flag.
class SlideshowProvider with ChangeNotifier {
  int _currentIndex = 0;
  bool _playing = false;

  int get currentIndex => _currentIndex;
  bool get playing => _playing;

  void setIndex(int idx) {
    _currentIndex = idx;
    notifyListeners();
  }

  void togglePlayPause() {
    _playing = !_playing;
    notifyListeners();
  }

  void stop() {
    _playing = false;
    _currentIndex = 0;
    notifyListeners();
  }
}
