import 'package:flutter/material.dart';

import '../models/event.dart';
import '../services/api_service.dart';

/// EventProvider handles fetching events and exposing loading/error/data.
class EventProvider with ChangeNotifier {
  final ApiService api;
  List<Event> _events = [];
  bool _loading = false;
  String? _error;

  EventProvider(this.api);

  List<Event> get events => _events;
  bool get loading => _loading;
  String? get error => _error;

  /// Fetch events from API. Call this once on screen init.
  Future<void> fetchEvents() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _events = await api.fetchEvents();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
