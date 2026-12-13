import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/widgets/wonder_image.dart';
import '../../core/widgets/async_state.dart';
import '../collection/collection_model.dart';
import '../collection/discovery_entry.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<CollectionModel>();

    final entries = model.journalEntries;

    return Scaffold(
      appBar: AppBar(title: const Text('Travel Journal')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: AsyncState(
              loading: model.loading,
              error: model.error,
              isEmpty: false,
              onRetry: () => model.load(),
              child: RefreshIndicator(
                onRefresh: model.load,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  children: [
                    _header(context),
                    const SizedBox(height: 24),
                    if (entries.isEmpty)
                      _empty(context)
                    else
                      ...entries.map((entry) => _entryCard(context, entry)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'THE SUMMER SCRAPBOOK  /  VOL. 01',
          style: TextStyle(letterSpacing: 2, fontSize: 11),
        ),
        const SizedBox(height: 12),
        Text(
          'Postcards from my world.',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 10),
        const Text(
          'Little stories, unforgettable places and moments worth keeping.',
        ),
      ],
    );
  }

  Widget _empty(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const Icon(Icons.auto_stories_outlined, size: 60),
            const SizedBox(height: 18),
            Text(
              'Your story begins here',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            const Text(
              'Add a personal note to a saved wonder or mark it as visited.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _entryCard(BuildContext context, DiscoveryEntry entry) {
    final discovery = entry.discovery;
    final date = discovery.visitedDate ?? discovery.createdAt;
    final dateLabel = MaterialLocalizations.of(context)
        .formatMediumDate(date.toLocal());

    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 20, 18, 4),
            child: Transform.rotate(
              angle: -0.025,
              child: Container(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 18),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFCF4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 12,
                      offset: const Offset(2, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 210,
                      width: double.infinity,
                      child: WonderImage(
                        title: entry.title,
                        url: entry.imageUrl,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      entry.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'PlayfairDisplay',
                        fontStyle: FontStyle.italic,
                        color: Color(0xFF294B38),
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 16,
                      color: Color(0xFFC69B49),
                    ),
                    const SizedBox(width: 8),
                    Expanded(child: Text(dateLabel)),
                    const Icon(Icons.favorite_border, color: Color(0xFFC69B49)),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 10),
                Text(
                  entry.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                Chip(
                  avatar: Icon(
                    discovery.isVisited
                        ? Icons.place_outlined
                        : Icons.bookmark_outline,
                    size: 18,
                  ),
                  label: Text(
                    discovery.isVisited ? 'Visited' : 'Personal notes',
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  discovery.notes.trim().isEmpty
                      ? 'A memory waiting to be written.'
                      : discovery.notes,
                  style: const TextStyle(
                    height: 1.8,
                    fontFamily: 'PlayfairDisplay',
                    fontStyle: FontStyle.italic,
                    fontSize: 19,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: Color(0xFFC69B49)),
                    const SizedBox(width: 5),
                    Text('${discovery.rating} / 5'),
                  ],
                ),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () =>
                      Navigator.of(context)
                          .pushNamed(AppRoutes.discoveryForm, arguments: entry),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit my story'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
