import 'package:flutter/material.dart';

import 'summer_place.dart';

class SummerCategories extends StatelessWidget {
  const SummerCategories({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final String selected;
  final ValueChanged<String> onSelected;

  static const icons = {
    'All': Icons.explore_outlined,
    'Secret Shores': Icons.waves,
    'Enchanted Forests': Icons.forest_outlined,
    'Lost Islands': Icons.beach_access_outlined,
    'Wild Escapes': Icons.terrain,
    'Forgotten Worlds': Icons.account_balance_outlined,
    "Nature's Secrets": Icons.auto_awesome_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final category in SummerPlace.categories)
            Padding(
              padding: const EdgeInsets.only(right: 9),
              child: ChoiceChip(
                avatar: Icon(
                  icons[category],
                  size: 19,
                  color: selected == category
                      ? scheme.onPrimary
                      : scheme.onSurface,
                ),
                label: Text(
                  category,
                  style: TextStyle(
                    color: selected == category
                        ? scheme.onPrimary
                        : scheme.onSurface,
                  ),
                ),
                selected: selected == category,
                selectedColor: scheme.primary,
                showCheckmark: false,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                onSelected: (_) => onSelected(category),
              ),
            ),
        ],
      ),
    );
  }
}
