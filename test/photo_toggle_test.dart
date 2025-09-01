import 'package:event_album/models/photo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Photo.toggleLike flips isLiked', () {
    final p = Photo(
      id: '1',
      eventId: '1',
      url: 'https://picsum.photos/200',
      isLiked: false,
    );
    expect(p.isLiked, false);
    p.toggleLike();
    expect(p.isLiked, true);
    p.toggleLike();
    expect(p.isLiked, false);
  });
}
