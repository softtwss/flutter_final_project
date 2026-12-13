import 'summer_place.dart';
import '../../core/widgets/wonder_image.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/navigation/app_routes.dart';
import '../collection/collection_model.dart';
import 'place.dart';

class PlaceDetailsScreen extends StatelessWidget {
  const PlaceDetailsScreen({super.key, required this.place});

  final Place place;

  Future<void> _openArticle(BuildContext context) async {
    final uri = Uri.tryParse(place.articleUrl);

    if (uri == null || uri.scheme != 'https') return;

    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not open article')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final saved = context.select<CollectionModel, bool>(
      (model) => model.containsPlace(place.id),
    );

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 360,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'place-${place.id}',
                child: _image(context),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: _content(context, saved),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _content(BuildContext context, bool saved) {
    final metadata = SummerPlace.find(place.title);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            Chip(
              avatar: const Icon(Icons.location_on_outlined, size: 18),
              label: Text(metadata?.country ?? 'Our world'),
            ),
            Chip(
              avatar: const Icon(Icons.explore_outlined, size: 18),
              label: Text(metadata?.category ?? 'World Wonders'),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const Text(
          'WONDERWALL  /  THE WORLD EDIT',
          style: TextStyle(
            letterSpacing: 2.5,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Color(0xFFC69B49),
          ),
        ),
        const SizedBox(height: 12),
        Text(place.title, style: Theme.of(context).textTheme.displaySmall),
        const SizedBox(height: 16),
        const Divider(),
        const SizedBox(height: 24),
        Text(
          place.description,
          style: const TextStyle(fontSize: 16, height: 1.7),
        ),
        const SizedBox(height: 24),

        if (metadata != null &&
            metadata.description.trim() != place.description.trim()) ...[
          Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.auto_awesome_outlined, size: 28),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Beyond the postcard',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          metadata.description,
                          style: const TextStyle(height: 1.6),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
        OutlinedButton.icon(
          onPressed: () => _openArticle(context),
          icon: const Icon(Icons.open_in_new),
          label: const Text('Read more on Wikipedia'),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: saved
                ? null
                : () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.discoveryForm,
                      arguments: place,
                    );
                  },
            icon: Icon(saved ? Icons.check : Icons.bookmark_add_outlined),
            label: Text(saved ? 'In your collection' : 'Save to my collection'),
          ),
        ),
        const SizedBox(height: 24),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF294B38),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Column(
            children: [
              Icon(Icons.explore_outlined, color: Color(0xFFE5B76B), size: 40),
              SizedBox(height: 12),
              Text(
                'Somewhere, a little magic awaits.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 23,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Keep exploring. Stay curious.',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Article and image source: Wikipedia / Wikimedia.',
          style: TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  Widget _image(BuildContext context) {
    return WonderImage(title: place.title, url: place.imageUrl);
  }
}
