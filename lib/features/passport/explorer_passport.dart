class ExplorerPassport {
  ExplorerPassport({
    required this.saved,
    required this.visited,
    required Set<String> countries,
  }) : countries = Set.unmodifiable(countries);

  final int saved;
  final int visited;
  final Set<String> countries;

  int get countryCount => countries.length;

  String get level {
    if (saved >= 30) return 'Legendary Explorer';
    if (saved >= 15) return 'World Wanderer';
    if (saved >= 5) return 'Adventurer';
    return 'Curious Explorer';
  }

  int get nextGoal {
    if (saved < 5) return 5;
    if (saved < 15) return 15;
    return 30;
  }

  double get progress => (saved / nextGoal).clamp(0.0, 1.0).toDouble();

  bool get firstDiscovery => saved >= 1;
  bool get collector => saved >= 5;
  bool get worldExplorer => countryCount >= 5;
  bool get firstAdventure => visited >= 1;
  bool get legendary => saved >= 30;
}
