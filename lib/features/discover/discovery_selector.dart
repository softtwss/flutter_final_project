import 'dart:math';

import '../catalogue/place.dart';

class DiscoverySelector {
  DiscoverySelector({Random? random}) : _random = random ?? Random();

  final Random _random;

  Place? daily(List<Place> places, DateTime date) {
    if (places.isEmpty) return null;

    final ordered = [...places]..sort((a, b) => a.title.compareTo(b.title));

    final day = DateTime.utc(date.year, date.month, date.day);

    final index = (day.millisecondsSinceEpoch ~/ 86400000) % ordered.length;

    return ordered[index];
  }

  Place? surprise(List<Place> places, {int? excludeId}) {
    if (places.isEmpty) return null;

    final available = places.where((place) => place.id != excludeId).toList();

    final pool = available.isEmpty ? places : available;

    return pool[_random.nextInt(pool.length)];
  }
}
