/// Model representing a Photo belonging to an Event.
class Photo {
  final String id;
  final String eventId;
  final String url;
  bool isLiked;

  Photo({
    required this.id,
    required this.eventId,
    required this.url,
    required this.isLiked,
  });

  /// Factory constructor to create [Photo] from JSON.
  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      id: json['id'] as String,
      eventId: json['eventId'] as String,
      url: json['url'] as String,
      isLiked: json['isLiked'] as bool,
    );
  }

  /// Convert [Photo] to JSON (useful for updates).
  Map<String, dynamic> toJson() {
    return {'id': id, 'eventId': eventId, 'url': url, 'isLiked': isLiked};
  }

  /// Toggle the like status
  void toggleLike() {
    isLiked = !isLiked;
  }
}
