import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/event.dart';
import '../models/photo.dart';

/// ApiService — simple wrapper for HTTP calls to mockapi.io
class ApiService {
  static const String baseUrl =
      'https://key.mockapi.io/api/v1';

  final http.Client client;
  ApiService({http.Client? client}) : client = client ?? http.Client();

  /// GET /events
  Future<List<Event>> fetchEvents() async {
    final res = await client.get(Uri.parse('$baseUrl/events'));
    if (res.statusCode == 200) {
      final List<dynamic> body = jsonDecode(res.body);
      return body
          .map((e) => Event.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load events (${res.statusCode})');
    }
  }

  /// GET /photos?eventId={eventId}
  Future<List<Photo>> fetchPhotos(String eventId) async {
    final res = await client.get(Uri.parse('$baseUrl/photos?eventId=$eventId'));
    if (res.statusCode == 200) {
      final List<dynamic> body = jsonDecode(res.body);
      return body
          .map((p) => Photo.fromJson(p as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load photos (${res.statusCode})');
    }
  }

  /// PUT /photos/:id  (update the photo; here we send full object)
  Future<Photo> updatePhoto(Photo photo) async {
    final res = await client.put(
      Uri.parse('$baseUrl/photos/${photo.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(photo.toJson()),
    );
    if (res.statusCode == 200) {
      return Photo.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
    } else {
      throw Exception('Failed to update photo (${res.statusCode})');
    }
  }
}
