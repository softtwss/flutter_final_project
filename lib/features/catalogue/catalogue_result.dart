import 'place.dart';

class CatalogueResult {
  const CatalogueResult(this.items, {this.fromCache = false});

  final List<Place> items;
  final bool fromCache;
}
