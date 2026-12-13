import 'package:flutter/material.dart';

import '../../core/widgets/wonder_image.dart';
import '../catalogue/place.dart';
import '../catalogue/summer_place.dart';
import '../challenge/challenge_banner.dart';

class DailyEscape extends StatelessWidget {
  const DailyEscape({
    super.key,
    required this.place,
    required this.onOpen,
    required this.onSurprise,
  });

  final Place place;
  final VoidCallback onOpen;
  final VoidCallback onSurprise;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.wb_sunny_outlined, color: Color(0xFFC69B49)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Your daily escape',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _dailyCard(context),
        const SizedBox(height: 12),
        _surpriseCard(context),
        const SizedBox(height: 12),
        const ChallengeBanner(),
      ],
    );
  }

  Widget _dailyCard(BuildContext context) {
    final metadata = SummerPlace.find(place.title);

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 230,
              width: double.infinity,
              child: WonderImage(title: place.title, url: place.imageUrl),
            ),
            Container(
              width: double.infinity,
              color: const Color(0xFF294B38),
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'DISCOVERY OF THE DAY',
                    style: TextStyle(
                      color: Color(0xFFE5B76B),
                      fontSize: 11,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    place.title,
                    style: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    metadata == null
                        ? 'A hidden wonder'
                        : '${metadata.country} · ${metadata.category}',
                    style: const TextStyle(color: Color(0xFFDDE9D8)),
                  ),
                  const SizedBox(height: 14),
                  const Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Discover today’s wonder',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      Icon(Icons.arrow_outward, color: Colors.white),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _surpriseCard(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      color: scheme.primaryContainer,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onSurprise,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(
                Icons.shuffle_rounded,
                size: 30,
                color: scheme.onPrimaryContainer,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Surprise me',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 5),
                    const Text('Let curiosity choose your next destination.'),
                  ],
                ),
              ),
              const Icon(Icons.arrow_outward),
            ],
          ),
        ),
      ),
    );
  }
}
