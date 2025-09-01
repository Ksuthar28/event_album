import 'dart:async';

import 'package:event_album/widgets/cached_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/photo.dart';
import '../providers/slideshow_provider.dart';

/// Simple slideshow with play/pause and stop.
/// PageView not required since we update index via provider timer.
class SlideshowScreen extends StatefulWidget {
  final List<Photo> photos;
  const SlideshowScreen({super.key, required this.photos});

  @override
  State<SlideshowScreen> createState() => _SlideshowScreenState();
}

class _SlideshowScreenState extends State<SlideshowScreen> {
  Timer? _timer;

  void _startTimer(SlideshowProvider prov) {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      final idx = prov.currentIndex;
      final next = (idx + 1) % widget.photos.length;
      prov.setIndex(next);
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SlideshowProvider(),
      builder: (context, child) {
        final prov = Provider.of<SlideshowProvider>(context);
        // start/stop timer when play state changes
        if (prov.playing && _timer == null) _startTimer(prov);
        if (!prov.playing && _timer != null) _stopTimer();

        final photo = widget.photos.isEmpty
            ? null
            : widget.photos[prov.currentIndex % widget.photos.length];

        return Scaffold(
          appBar: AppBar(title: const Text('Slideshow')),
          body: photo == null
              ? const Center(child: Text('No photos'))
              : Column(
                  children: [
                    Expanded(
                      child: Center(
                        child: CachedImage(photo.url, fit: BoxFit.contain),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: Icon(
                            prov.playing ? Icons.pause : Icons.play_arrow,
                          ),
                          onPressed: prov.togglePlayPause,
                        ),
                        IconButton(
                          icon: const Icon(Icons.stop),
                          onPressed: prov.stop,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
        );
      },
    );
  }
}
