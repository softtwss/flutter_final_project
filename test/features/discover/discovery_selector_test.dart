import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:wonderwall/features/catalogue/place.dart';
import 'package:wonderwall/features/discover/discovery_selector.dart';

void main() {
  const places = [
    Place(
      id: 1,
      title: 'Palawan',
      description: 'Tropical islands',
      articleUrl: 'https://en.wikipedia.org/wiki/Palawan',
    ),
    Place(
      id: 2,
      title: 'Socotra',
      description: 'Dragon blood trees',
      articleUrl: 'https://en.wikipedia.org/wiki/Socotra',
    ),
    Place(
      id: 3,
      title: 'Lofoten',
      description: 'Coastal mountains',
      articleUrl: 'https://en.wikipedia.org/wiki/Lofoten',
    ),
  ];

  final selector = DiscoverySelector(random: Random(42));

  test('Daily discovery stays stable during the day', () {
    expect(
      selector.daily(places, DateTime(2026, 12, 11, 8))?.id,
      selector.daily(places, DateTime(2026, 12, 11, 22))?.id,
    );
  });

  test('Daily discovery changes the next day', () {
    expect(
      selector.daily(places, DateTime(2026, 12, 11))?.id,
      isNot(selector.daily(places, DateTime(2026, 12, 12))?.id),
    );
  });

  test('Daily discovery ignores list order', () {
    final date = DateTime(2026, 12, 11);

    expect(
      selector.daily(places, date)?.id,
      selector.daily(places.reversed.toList(), date)?.id,
    );
  });

  test('Surprise avoids previous place', () {
    expect(selector.surprise(places, excludeId: 1)?.id, isNot(1));
  });

  test('Empty catalogue returns null', () {
    expect(selector.daily([], DateTime(2026)), isNull);
    expect(selector.surprise([]), isNull);
  });

  test('Surprise supports single place', () {
    expect(selector.surprise([places.first], excludeId: 1)?.id, 1);
  });
}
