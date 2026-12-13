import 'package:flutter_test/flutter_test.dart';
import 'package:wonderwall/features/catalogue/place.dart';

void main() {
  final json = <String, dynamic>{
    'pageid': 489570,
    'title': 'Socotra',
    'extract': 'A beautiful island.',
    'fullurl': 'https://en.wikipedia.org/wiki/Socotra',
    'thumbnail': {
      'source': 'https://example.com/socotra.jpg',
      'width': 800,
      'height': 600,
    },
  };

  test('Place parses valid JSON', () {
    final place = Place.fromJson(json);

    expect(place.id, 489570);
    expect(place.title, 'Socotra');
    expect(place.thumbnail?.width, 800);
  });

  test('Place supports nullable thumbnail', () {
    final data = Map<String, dynamic>.from(json)..remove('thumbnail');

    final place = Place.fromJson(data);

    expect(place.thumbnail, isNull);
  });

  test('Place JSON round trip', () {
    final original = Place.fromJson(json);
    final restored = Place.fromJson(original.toJson());

    expect(restored.id, original.id);
    expect(restored.title, original.title);
    expect(restored.imageUrl, original.imageUrl);
  });

  test('Place rejects invalid ID type', () {
    final data = Map<String, dynamic>.from(json)..['pageid'] = 'invalid';

    expect(() => Place.fromJson(data), throwsA(isA<TypeError>()));
  });

  test('Place copyWith preserves original', () {
    final original = Place.fromJson(json);
    final updated = original.copyWith(title: 'New title');

    expect(original.title, 'Socotra');
    expect(updated.title, 'New title');
    expect(updated.id, original.id);
  });
}
