import 'package:flutter/material.dart';

import '../../core/widgets/wonder_image.dart';
import 'place.dart';

class SummerBanner extends StatelessWidget {
  const SummerBanner({super.key, required this.place, required this.onTap});

  final Place place;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Explore ${place.title}',
      child: GestureDetector(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: SizedBox(
            height: 350,
            child: Stack(
              fit: StackFit.expand,
              children: [
                WonderImage(title: place.title, url: place.imageUrl),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x08000000),
                        Color(0x00000000),
                        Color(0xAA102A20),
                      ],
                      stops: [0, 0.35, 1],
                    ),
                  ),
                ),
                _content(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xE6FFF8E7),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Text(
              '☀  THE SUMMER EDIT',
              style: TextStyle(
                color: Color(0xFF294B38),
                fontWeight: FontWeight.bold,
                fontSize: 11,
                letterSpacing: 1.4,
              ),
            ),
          ),
          const Spacer(),
          Text(
            'Somewhere\nwonderful awaits.',
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.displaySmall
                ?.copyWith(color: Colors.white, height: 1.12),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  place.title,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
              const CircleAvatar(
                radius: 23,
                backgroundColor: Color(0xFFF8F4E8),
                foregroundColor: Color(0xFF294B38),
                child: Icon(Icons.arrow_outward),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
