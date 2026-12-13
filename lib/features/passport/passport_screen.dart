import '../../core/widgets/async_state.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../catalogue/summer_place.dart';
import '../collection/collection_model.dart';
import 'explorer_passport.dart';

class PassportScreen extends StatelessWidget {
  const PassportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final collection = context.watch<CollectionModel>();

    final countries = collection.entries
        .map((entry) => SummerPlace.find(entry.title)?.country)
        .whereType<String>()
        .toSet();

    final passport = ExplorerPassport(
      saved: collection.totalCount,
      visited: collection.visitedCount,
      countries: countries,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Explorer Passport')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: AsyncState(
              loading: collection.loading,
              error: collection.error,
              isEmpty: false,
              onRetry: () => collection.load(),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _cover(context, passport),
                  const SizedBox(height: 24),
                  _statistics(context, passport),
                  const SizedBox(height: 28),
                  Text(
                    'Your passport stamps',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: _stamps(passport),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Countries in your collection',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  if (countries.isEmpty)
                    const Text('Save your first wonder to begin.')
                  else
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: countries
                          .map(
                            (country) => Chip(
                              avatar: const Icon(Icons.public, size: 18),
                              label: Text(country),
                            ),
                          )
                          .toList(),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _cover(BuildContext context, ExplorerPassport passport) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF294B38),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE5B76B), width: 2),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.explore_outlined,
            size: 90,
            color: Color(0xFFE5B76B),
          ),
          const SizedBox(height: 8),
          const Text(
            'INTERNATIONAL DISCOVERY CLUB',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFFE5B76B),
              fontSize: 9,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'W O N D E R W A L L',
            style: TextStyle(color: Color(0xFFE5B76B), letterSpacing: 3),
          ),
          const SizedBox(height: 12),
          Text(
            'Explorer Passport',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            passport.level,
            style: const TextStyle(color: Color(0xFFE5B76B), fontSize: 17),
          ),
          const SizedBox(height: 26),
          LinearProgressIndicator(
            value: passport.progress,
            color: const Color(0xFFE5B76B),
            backgroundColor: Colors.white24,
            borderRadius: BorderRadius.circular(10),
          ),
          const SizedBox(height: 10),
          Text(
            '${passport.saved} / ${passport.nextGoal} wonders',
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          const Text(
            'Collect moments, not things.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }

  Widget _statistics(BuildContext context, ExplorerPassport passport) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _stat(context, Icons.bookmark_outline, passport.saved, 'Saved'),
        _stat(context, Icons.public, passport.countryCount, 'Countries'),
        _stat(context, Icons.place_outlined, passport.visited, 'Visited'),
      ],
    );
  }

  Widget _stat(BuildContext context, IconData icon, int value, String label) {
    return SizedBox(
      width: 100,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icon),
              const SizedBox(height: 8),
              Text('$value', style: Theme.of(context).textTheme.headlineMedium),
              Text(label, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _stamps(ExplorerPassport passport) {
    return [
      _stamp(
        'First Wonder',
        'Save your first place',
        Icons.auto_awesome,
        passport.firstDiscovery,
      ),
      _stamp(
        'Little Collector',
        'Save five wonders',
        Icons.collections_bookmark,
        passport.collector,
      ),
      _stamp(
        'Across the World',
        'Collect places from five countries',
        Icons.public,
        passport.worldExplorer,
      ),
      _stamp(
        'First Adventure',
        'Mark your first place as visited',
        Icons.landscape,
        passport.firstAdventure,
      ),
      _stamp(
        'Legendary Explorer',
        'Save thirty wonders',
        Icons.workspace_premium,
        passport.legendary,
      ),
    ];
  }

  Widget _stamp(
    String title,
    String description,
    IconData icon,
    bool unlocked,
  ) {
    final ink = unlocked ? const Color(0xFF438F89) : Colors.grey;

    return SizedBox(
      width: 145,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ink.withValues(alpha: 0.5)),
        ),
        child: Column(
          children: [
            Transform.rotate(
              angle: unlocked ? -0.12 : 0,
              child: Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: ink, width: 3),
                ),
                child: Center(
                  child: Container(
                    width: 78,
                    height: 78,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: ink),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(icon, color: ink, size: 30),
                        const SizedBox(height: 4),
                        Text(
                          unlocked ? 'APPROVED' : 'LOCKED',
                          style: TextStyle(
                            color: ink,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
