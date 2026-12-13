import '../discover/surprise_screen.dart';
import '../discover/daily_escape.dart';
import '../discover/discovery_selector.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/widgets/async_state.dart';
import 'catalogue_model.dart';
import 'place.dart';
import 'place_card.dart';
import 'summer_banner.dart';
import 'summer_categories.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _search = TextEditingController();

  final _selector = DiscoverySelector();
  int? _lastSurpriseId;

  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onSearch(String value) {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      unawaited(context.read<CatalogueModel>().load(query: value));
    });
  }

  void _openPlace(Place place) {
    Navigator.pushNamed(context, AppRoutes.details, arguments: place);
  }

  void _surprise(CatalogueModel model) {
    final place = _selector.surprise(model.items, excludeId: _lastSurpriseId);

    if (place == null) return;

    _lastSurpriseId = place.id;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            SurpriseScreen(places: model.items, initialPlace: place),
      ),
    );
  }

  Widget _dailyEscape(CatalogueModel model) {
    final place = _selector.daily(model.items, DateTime.now());

    if (place == null) {
      return const SizedBox.shrink();
    }

    return DailyEscape(
      place: place,
      onOpen: () => _openPlace(place),
      onSurprise: () => _surprise(model),
    );
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<CatalogueModel>();

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                child: _brand(context),
              ),
              Expanded(
                child: AsyncState(
                  loading: model.loading,
                  error: model.error,
                  isEmpty: false,
                  onRetry: () => unawaited(model.load()),
                  child: _content(context, model),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _brand(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'WONDERWALL',
                style: TextStyle(
                  color: scheme.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Endless Summer. Hidden Wonders.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        const Icon(Icons.wb_sunny_outlined, size: 32, color: Color(0xFFC69B49)),
      ],
    );
  }

  Widget _content(BuildContext context, CatalogueModel model) {
    return RefreshIndicator(
      onRefresh: model.load,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            sliver: SliverToBoxAdapter(child: _intro(context, model)),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: SummerCategories(
                selected: model.category,
                onSelected: model.selectCategory,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 16),
            sliver: SliverToBoxAdapter(child: _sectionHeader(context, model)),
          ),
          if (model.filteredItems.isEmpty)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Center(
                  child: Text('No wonders found. Try another search.'),
                ),
              ),
            )
          else
            _placesGrid(model),
          const SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
      ),
    );
  }

  Widget _intro(BuildContext context, CatalogueModel model) {
    final featured = model.featuredPlace;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'The world is yours\nto discover.',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 10),
        const Text(
          'Secret shores, wild forests and places '
          'that feel like another world.',
        ),
        const SizedBox(height: 20),
        _searchField(),
        if (model.fromCache)
          const Padding(
            padding: EdgeInsets.only(top: 12),
            child: Text('Showing previously saved places'),
          ),
        if (featured != null && model.query.isEmpty) ...[
          const SizedBox(height: 22),
          SummerBanner(place: featured, onTap: () => _openPlace(featured)),
          const SizedBox(height: 24),
          _dailyEscape(model),

          const SizedBox(height: 24),
        ],
      ],
    );
  }

  Widget _searchField() {
    return TextField(
      controller: _search,
      onChanged: _onSearch,
      textInputAction: TextInputAction.search,
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      decoration: InputDecoration(
        hintText: 'Find your next wonder...',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            _search.clear();
            _onSearch('');
          },
        ),
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, CatalogueModel model) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          model.category == 'All' ? 'Hidden gems' : model.category,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 5),
        Text(
          '${model.filteredItems.length} extraordinary places',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _placesGrid(CatalogueModel model) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.crossAxisExtent;

          final columns = width >= 900
              ? 3
              : width >= 600
              ? 2
              : 1;

          return SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisExtent: 320,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            delegate: SliverChildBuilderDelegate((context, index) {
              final place = model.filteredItems[index];

              return PlaceCard(place: place, onTap: () => _openPlace(place));
            }, childCount: model.filteredItems.length),
          );
        },
      ),
    );
  }
}
