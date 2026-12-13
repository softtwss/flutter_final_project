import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/async_state.dart';
import '../collection/collection_model.dart';
import 'explorer_insights.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<CollectionModel>();
    final insights = ExplorerInsights(model.entries);

    return Scaffold(
      appBar: AppBar(title: const Text('Explorer Insights')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: AsyncState(
              loading: model.loading,
              error: model.error,
              isEmpty: false,
              onRetry: () => model.load(),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    'Your world in numbers.',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 10),
                  const Text('Every little discovery counts.'),
                  const SizedBox(height: 24),
                  _stats(context, insights),
                  const SizedBox(height: 24),
                  _progress(context, insights),
                  const SizedBox(height: 24),
                  _categories(context, insights),
                  const SizedBox(height: 24),
                  _personality(context, insights),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _stats(BuildContext context, ExplorerInsights insights) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 600 ? 4 : 2;
        final width = (constraints.maxWidth - (columns - 1) * 12) / columns;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _stat(
              context,
              width,
              Icons.bookmark_outline,
              '${insights.total}',
              'Saved wonders',
            ),
            _stat(
              context,
              width,
              Icons.public,
              '${insights.countries}',
              'Countries',
            ),
            _stat(
              context,
              width,
              Icons.place_outlined,
              '${insights.visited}',
              'Visited',
            ),
            _stat(
              context,
              width,
              Icons.star_outline,
              insights.averageRating.toStringAsFixed(1),
              'Average rating',
            ),
          ],
        );
      },
    );
  }

  Widget _stat(
    BuildContext context,
    double width,
    IconData icon,
    String value,
    String label,
  ) {
    return SizedBox(
      width: width,
      child: Card(
        color: Theme.of(context).colorScheme.primaryContainer,
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 28),
              const SizedBox(height: 14),
              Text(value, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 5),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }

  Widget _progress(BuildContext context, ExplorerInsights insights) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              'THE JOURNEY SO FAR',
              style: TextStyle(
                letterSpacing: 2,
                color: Color(0xFFC69B49),
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 170,
              height: 170,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: insights.visitedProgress,
                      strokeWidth: 15,
                      strokeCap: StrokeCap.round,
                      backgroundColor: Theme.of(context)
                          .colorScheme
                          .primaryContainer,
                      color: const Color(0xFF438F89),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${(insights.visitedProgress * 100).round()}%',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const Text('Explored'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'From dreams to memories',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            Text(
              '${insights.visited} of ${insights.total} saved wonders visited',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _categories(BuildContext context, ExplorerInsights insights) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your favourite categories',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        if (insights.categories.isEmpty)
          const Text('Save a wonder to discover your interests.')
        else
          ...insights.categories.entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(entry.key)),
                      Text('${entry.value}'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: entry.value / insights.total,
                    color: const Color(0xFF438F89),
                    minHeight: 14,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _personality(BuildContext context, ExplorerInsights insights) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF294B38),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Icon(
              Icons.explore_outlined,
              color: Color(0xFFE5B76B),
              size: 80,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'YOUR EXPLORER PERSONALITY',
            style: TextStyle(
              color: Color(0xFFE5B76B),
              letterSpacing: 1.5,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            insights.personality,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 12),
          const Text(
            'Inspired by the places you love.',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
