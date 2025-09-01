import 'package:event_album/screens/slideshow_screen.dart';
import 'package:event_album/widgets/cached_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/photo_provider.dart';
import '../widgets/error_retry.dart';
import 'photo_detail_screen.dart';

/// Photo grid screen obtains PhotoProvider from parent route's ChangeNotifierProvider.
class PhotoGridScreen extends StatelessWidget {
  final String? eventName;

  const PhotoGridScreen({super.key, this.eventName});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<PhotoProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(eventName ?? 'Photos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.slideshow),
            onPressed: () {
              if (!prov.loading && prov.photos.isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SlideshowScreen(photos: prov.photos),
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: Builder(
        builder: (_) {
          if (prov.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (prov.error != null) {
            return ErrorRetry(message: prov.error!, onRetry: prov.fetchPhotos);
          }
          final photos = prov.photos;
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: photos.length,
            itemBuilder: (_, i) {
              final p = photos[i];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChangeNotifierProvider.value(
                        value: prov, // re-use the same PhotoProvider
                        child: PhotoDetailScreen(photo: p),
                      ),
                    ),
                  );
                },
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CachedImage(p.url, fit: BoxFit.cover),
                    ),
                    if (p.isLiked)
                      const Positioned(
                        right: 4,
                        top: 4,
                        child: Icon(Icons.favorite, color: Colors.red),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
