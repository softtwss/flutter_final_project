import 'package:flutter_test/flutter_test.dart';
import 'package:wonderwall/features/collection/discovery.dart';

void main() {
  final json = <String, dynamic>{
    'id': '1',
    'placeId': '489570',
    'userId': 'user01',
    'status': 'want_to_visit',
    'rating': 5,
    'notes': 'My dream destination',
    'createdAt': '2026-12-05T18:15:00Z',
    'plannedDate': '2027-06-15',
    'visitedDate': null,
  };

  test('Discovery parses JSON', () {
    final discovery = Discovery.fromJson(json);

    expect(discovery.id, '1');
    expect(discovery.rating, 5.0);
    expect(discovery.notes, 'My dream destination');
  });

  test('Nullable visited date is supported', () {
    final discovery = Discovery.fromJson(json);

    expect(discovery.visitedDate, isNull);
    expect(discovery.isVisited, isFalse);
  });

  test('Visited status is derived correctly', () {
    final data = Map<String, dynamic>.from(json)..['status'] = 'visited';

    expect(Discovery.fromJson(data).isVisited, isTrue);
  });

  test('Discovery JSON round trip', () {
    final original = Discovery.fromJson(json);
    final restored = Discovery.fromJson(original.toJson());

    expect(restored.id, original.id);
    expect(restored.rating, original.rating);
    expect(restored.createdAt, original.createdAt);
    expect(restored.plannedDate, original.plannedDate);
  });

  test('Invalid rating type is rejected', () {
    final data = Map<String, dynamic>.from(json)..['rating'] = 'invalid';

    expect(() => Discovery.fromJson(data), throwsA(isA<TypeError>()));
  });

  test('Invalid date is rejected', () {
    final data = Map<String, dynamic>.from(json)
      ..['createdAt'] = 'invalid-date';

    expect(() => Discovery.fromJson(data), throwsFormatException);
  });
}
