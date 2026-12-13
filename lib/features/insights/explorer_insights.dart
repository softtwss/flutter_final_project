import '../catalogue/summer_place.dart';
import '../collection/discovery_entry.dart';

class ExplorerInsights {
  ExplorerInsights(List<DiscoveryEntry> entries)
    : _entries = List.unmodifiable(entries);

  final List<DiscoveryEntry> _entries;

  int get total => _entries.length;

  int get visited =>
      _entries.where((entry) => entry.discovery.isVisited).length;

  int get countries => _entries
      .map((entry) => SummerPlace.find(entry.title)?.country)
      .whereType<String>()
      .toSet()
      .length;

  double get averageRating {
    if (_entries.isEmpty) return 0;

    return _entries.fold<double>(
          0,
          (sum, entry) => sum + entry.discovery.rating,
        ) /
        total;
  }

  double get visitedProgress => total == 0 ? 0 : visited / total;

  Map<String, int> get categories {
    final counts = <String, int>{};

    for (final entry in _entries) {
      final category = SummerPlace.find(entry.title)?.category ?? 'Other';

      counts.update(category, (value) => value + 1, ifAbsent: () => 1);
    }

    final sorted = counts.entries.toList()
      ..sort((a, b) {
        final count = b.value.compareTo(a.value);
        return count != 0 ? count : a.key.compareTo(b.key);
      });

    return Map.unmodifiable(Map.fromEntries(sorted));
  }

  String get personality {
    if (categories.isEmpty) return 'Curious Explorer';

    return switch (categories.keys.first) {
      'Secret Shores' => 'Ocean Dreamer',
      'Enchanted Forests' => 'Forest Soul',
      'Lost Islands' => 'Island Wanderer',
      'Wild Escapes' => 'Wild Adventurer',
      'Forgotten Worlds' => 'History Hunter',
      "Nature's Secrets" => 'Nature Detective',
      _ => 'Curious Explorer',
    };
  }
}
