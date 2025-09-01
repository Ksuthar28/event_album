/// Model representing an Event fetched from the API.
class Event {
  final String id;
  final String name;
  final String thumbnailUrl;

  Event({required this.id, required this.name, required this.thumbnailUrl});

  /// Factory constructor to create [Event] from JSON.
  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] as String,
      name: json['name'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
    );
  }
}
