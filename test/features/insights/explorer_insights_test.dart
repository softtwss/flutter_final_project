import 'package:flutter_test/flutter_test.dart';
import 'package:wonderwall/features/insights/explorer_insights.dart';
import 'package:wonderwall/features/catalogue/place.dart';
import 'package:wonderwall/features/collection/discovery.dart';
import 'package:wonderwall/features/collection/discovery_entry.dart';

DiscoveryEntry entry(
  String title, {
  double rating = 4,
  String status = 'want_to_visit',
}) {
  return DiscoveryEntry(
    place: Place(
      id: 1,
      title: title,
      description: 'A wonderful place',
      articleUrl: 'https://en.wikipedia.org',
    ),
    discovery: Discovery(
      id: title,
      placeId: '1',
      userId: 'user01',
      status: status,
      rating: rating,
      notes: '',
      createdAt: DateTime(2026, 12, 11),
    ),
  );
}

void main() {
  test('Empty collection has zero statistics', () {
    final insights = ExplorerInsights([]);

    expect(insights.total, 0);
    expect(insights.visited, 0);
    expect(insights.countries, 0);
    expect(insights.averageRating, 0);
    expect(insights.visitedProgress, 0);
    expect(insights.categories, isEmpty);
  });

  test('Average rating is calculated correctly', () {
    final insights = ExplorerInsights([
      entry('Socotra', rating: 5),
      entry('Palawan', rating: 3),
    ]);

    expect(insights.averageRating, 4);
  });

  test('Visited progress is calculated correctly', () {
    final insights = ExplorerInsights([
      entry('Socotra', status: 'visited'),
      entry('Palawan'),
    ]);

    expect(insights.visited, 1);
    expect(insights.visitedProgress, 0.5);
  });

  test('Countries are counted without duplicates', () {
    final insights = ExplorerInsights([
      entry('Pamukkale'),
      entry('Cappadocia'),
      entry('Socotra'),
    ]);

    expect(insights.countries, 2);
  });

  test('Unknown place belongs to Other category', () {
    final insights = ExplorerInsights([entry('Unknown place')]);

    expect(insights.categories['Other'], 1);
  });

  test('Secret Shores unlocks Ocean Dreamer', () {
    final insights = ExplorerInsights([
      entry('Navagio Beach'),
      entry('Cala Goloritzé'),
    ]);

    expect(insights.personality, 'Ocean Dreamer');
  });
}
