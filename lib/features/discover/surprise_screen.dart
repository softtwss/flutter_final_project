import 'package:flutter/material.dart';

import '../../core/navigation/app_routes.dart';
import '../../core/widgets/wonder_image.dart';
import '../catalogue/place.dart';
import '../catalogue/summer_place.dart';
import 'discovery_selector.dart';

class SurpriseScreen extends StatefulWidget {
  const SurpriseScreen({
    super.key,
    required this.places,
    required this.initialPlace,
  });

  final List<Place> places;
  final Place initialPlace;

  @override
  State<SurpriseScreen> createState() => _SurpriseScreenState();
}

class _SurpriseScreenState extends State<SurpriseScreen> {
  final _selector = DiscoverySelector();
  late Place _place;
  bool _revealed = false;

  @override
  void initState() {
    super.initState();
    _place = widget.initialPlace;
  }

  void _another() {
    final next = _selector.surprise(widget.places, excludeId: _place.id);

    if (next == null) return;

    setState(() {
      _place = next;
      _revealed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Surprise me')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const Text(
                  'THE MYSTERY EDIT',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    letterSpacing: 4,
                    color: Color(0xFFC69B49),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 550),
                  child: _revealed ? _destination(context) : _envelope(context),
                ),
                const SizedBox(height: 24),
                _actions(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _envelope(BuildContext context) {
    return Container(
      key: const ValueKey('closed'),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF294B38), Color(0xFF172E28)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFE5B76B)),
      ),
      child: Column(
        children: [
          const Icon(Icons.auto_awesome, color: Color(0xFFE5B76B), size: 36),
          const SizedBox(height: 36),
          const Icon(Icons.mail_outline, color: Color(0xFFE5B76B), size: 100),
          const SizedBox(height: 32),
          Text(
            'A postcard from somewhere...',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 16),
          const Text(
            'Some of the best discoveries are unexpected.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 24),
          const Text(
            'SEALED WITH CURIOSITY',
            style: TextStyle(
              color: Color(0xFFE5B76B),
              letterSpacing: 2,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _destination(BuildContext context) {
    final metadata = SummerPlace.find(_place.title);

    return Card(
      key: ValueKey(_place.id),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 290,
                width: double.infinity,
                child: WonderImage(title: _place.title, url: _place.imageUrl),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              metadata?.country.toUpperCase() ?? 'HIDDEN WONDER',
              style: const TextStyle(
                letterSpacing: 3,
                color: Color(0xFFC69B49),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _place.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            Text(
              metadata?.description ?? _place.description,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _actions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: () {
            if (!_revealed) {
              setState(() => _revealed = true);
            } else {
              Navigator.pushNamed(
                context,
                AppRoutes.details,
                arguments: _place,
              );
            }
          },
          icon: Icon(_revealed ? Icons.explore_outlined : Icons.auto_awesome),
          label: Text(_revealed ? 'Explore this wonder' : 'Open my postcard'),
        ),
        if (_revealed) ...[
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _another,
            icon: const Icon(Icons.shuffle),
            label: const Text('Surprise me again'),
          ),
        ],
      ],
    );
  }
}
