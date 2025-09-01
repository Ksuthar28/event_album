import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/event_provider.dart';
import '../providers/photo_provider.dart';
import '../services/api_service.dart';
import '../widgets/cached_image.dart';
import '../widgets/error_retry.dart';
import 'photo_grid_screen.dart';

/// Event list screen — uses EventProvider (global in main).
/// Tapping an event navigates to PhotoGridScreen.
class EventListScreen extends StatefulWidget {
  const EventListScreen({super.key});

  @override
  State<EventListScreen> createState() => _EventListScreenState();
}

class _EventListScreenState extends State<EventListScreen> {
  late EventProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = Provider.of<EventProvider>(context, listen: false);
    // Fetch events on load
    Future.microtask(() {
      _provider.fetchEvents();
    });
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<EventProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Event Album')),
      body: Builder(
        builder: (ctx) {
          if (prov.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (prov.error != null) {
            return ErrorRetry(message: prov.error!, onRetry: prov.fetchEvents);
          }
          final events = prov.events;
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: events.length,
            itemBuilder: (_, i) {
              final e = events[i];
              return GestureDetector(
                onTap: () {
                  var provider = PhotoProvider(
                    api: ctx.read<ApiService>(),
                    eventId: e.id,
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChangeNotifierProvider(
                        create: (ctx) => provider..fetchPhotos(),
                        child: PhotoGridScreen(eventName: e.name),
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                  height: 160, // Adjust height as needed
                  child: Stack(
                    children: [
                      /// Event Thumbnail
                      Positioned.fill(
                        child: CachedImage(
                          e.thumbnailUrl,
                          fit: BoxFit.cover,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      /// Overlay Name at Bottom-Left
                      Positioned(
                        left: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: const BoxDecoration(
                            color: Colors.amber, // Background for text
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(8),
                            ),
                          ),
                          child: Text(
                            e.name,
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
