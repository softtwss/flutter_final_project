import '../catalogue/place.dart';
import 'discovery.dart';

class DiscoveryEntry {
  const DiscoveryEntry({required this.discovery, this.place});

  final Discovery discovery;
  final Place? place;

  String get title => place?.title ?? 'Unavailable place';

  String? get imageUrl => place?.imageUrl;
}
