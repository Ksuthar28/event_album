import 'package:event_album/widgets/cached_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/photo.dart';
import '../providers/photo_provider.dart';
import '../services/api_service.dart';

/// Full-size photo view with Like button.
/// This screen receives a Photo object and displays it.
/// For persistence, it uses a local ApiService instance (or you could read Provider).
class PhotoDetailScreen extends StatefulWidget {
  final Photo photo;

  const PhotoDetailScreen({super.key, required this.photo});

  @override
  State<PhotoDetailScreen> createState() => _PhotoDetailScreenState();
}

class _PhotoDetailScreenState extends State<PhotoDetailScreen> {
  late Photo photo;
  late ApiService api;

  @override
  void initState() {
    super.initState();
    photo = widget.photo;
    api = ApiService(); // small instance — fine for demo (or use Provider)
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PhotoProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Photos')),
          body: Column(
            children: [
              Expanded(
                child: Center(
                  child: CachedImage(photo.url, fit: BoxFit.contain),
                ),
              ),
              IconButton(
                icon: Icon(
                  photo.isLiked ? Icons.favorite : Icons.favorite_border,
                  color: photo.isLiked ? Colors.red : null,
                  size: 32,
                ),
                onPressed: () {
                  provider.toggleLike(photo.id);
                },
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}
