import '../catalogue/summer_place.dart';
import '../../core/widgets/wonder_image.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/widgets/async_state.dart';
import '../profile/settings_model.dart';
import 'collection_model.dart';
import 'discovery_entry.dart';
import 'discovery_status.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  String? _filter;

  static const filters = [
    'All discoveries',
    'Want to visit',
    'Discovered',
    'Planning',
    'Visited',
  ];

  @override
  Widget build(BuildContext context) {
    final model = context.watch<CollectionModel>();
    final preferred = context.watch<SettingsModel>().defaultFilter;
    final filter = _filter ?? preferred;

    final entries = model.entries.where((entry) {
      return filter == 'All discoveries' ||
          DiscoveryStatus.fromValue(entry.discovery.status).label == filter;
    }).toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MY LITTLE WORLD',
              style: TextStyle(
                letterSpacing: 3,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Memories in the making.',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            const Text('Every adventure begins with a little curiosity.'),
            const SizedBox(height: 16),
            _statistics(model),
            const SizedBox(height: 20),
            _filters(filter),
            const SizedBox(height: 16),
            Expanded(
              child: AsyncState(
                loading: model.loading,
                error: model.error,
                isEmpty: entries.isEmpty,
                emptyMessage: 'No discoveries in this collection yet.',
                onRetry: () => unawaited(model.load()),
                child: RefreshIndicator(
                  onRefresh: model.load,

                  child: _collectionList(entries, model),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _collectionList(List<DiscoveryEntry> entries, CollectionModel model) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 700 ? 2 : 1;

        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(bottom: 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final first = index * columns;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0; i < columns; i++) ...[
                          if (i > 0) const SizedBox(width: 16),
                          Expanded(
                            child: first + i < entries.length
                                ? _entryCard(entries[first + i], model)
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ],
                    ),
                  );
                }, childCount: (entries.length / columns).ceil()),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _statistics(CollectionModel model) {
    return Row(
      children: [
        _stat('Saved', model.totalCount),
        const SizedBox(width: 8),
        _stat('Planning', model.planningCount),
        const SizedBox(width: 8),
        _stat('Visited', model.visitedCount),
      ],
    );
  }

  Widget _stat(String label, int count) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Text('$count', style: Theme.of(context).textTheme.headlineMedium),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filters(String filter) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((value) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(value),
              selected: filter == value,
              onSelected: (_) {
                setState(() => _filter = value);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _entryCard(DiscoveryEntry entry, CollectionModel model) {
    final discovery = entry.discovery;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 240,
            width: double.infinity,
            child: WonderImage(title: entry.title, url: entry.imageUrl),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                if (SummerPlace.find(entry.title) case final metadata?)
                  Text(
                    metadata.country,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                const SizedBox(height: 8),
                Chip(
                  label: Text(
                    DiscoveryStatus.fromValue(discovery.status).label,
                  ),
                ),
                Text('Rating: ${discovery.rating.toStringAsFixed(1)}/5'),
                if (discovery.notes.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    discovery.notes,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: model.saving
                          ? null
                          : () => Navigator.pushNamed(
                              context,
                              AppRoutes.discoveryForm,
                              arguments: entry,
                            ),
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Edit'),
                    ),
                    IconButton(
                      tooltip: 'Delete discovery',
                      onPressed: model.saving
                          ? null
                          : () => _confirmDelete(entry, model),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(
    DiscoveryEntry entry,
    CollectionModel model,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove discovery?'),
        content: Text('Remove ${entry.title} from your collection?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final deleted = await model.delete(entry.discovery.id);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          deleted ? 'Discovery removed' : 'Could not remove discovery',
        ),
      ),
    );
  }
}
