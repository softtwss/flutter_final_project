import 'summer_place.dart';
import '../../core/api/api_exception.dart';
import 'catalogue_repository.dart';
import 'catalogue_result.dart';
import 'place.dart';

class FakeCatalogueRepository implements CatalogueRepository {
  FakeCatalogueRepository({this.fail = false});

  bool fail;

  static const originalPlaces = [
    Place(
      id: 489570,
      title: 'Socotra',
      description:
          'An extraordinary island in Yemen known for '
          'its unique dragon blood trees and biodiversity.',
      articleUrl: 'https://en.wikipedia.org/wiki/Socotra',
    ),
    Place(
      id: -2,
      title: 'Lake Hillier',
      description: 'A remarkable pink lake in Western Australia.',
      articleUrl: 'https://en.wikipedia.org/wiki/Lake_Hillier',
    ),
    Place(
      id: -3,
      title: 'Salar de Uyuni',
      description:
          'The vast salt flat of Bolivia, famous for '
          'its mirror-like reflections.',
      articleUrl: 'https://en.wikipedia.org/wiki/Salar_de_Uyuni',
    ),
    Place(
      id: -4,
      title: 'Pamukkale',
      description:
          'White mineral terraces and thermal waters '
          'in Türkiye.',
      articleUrl: 'https://en.wikipedia.org/wiki/Pamukkale',
    ),
    Place(
      id: -5,
      title: 'Petra',
      description:
          'An ancient city carved into sandstone cliffs '
          'in Jordan.',
      articleUrl: 'https://en.wikipedia.org/wiki/Petra',
    ),
    Place(
      id: -6,
      title: 'Cappadocia',
      description:
          'A historical region known for its unusual '
          'rock formations and underground cities.',
      articleUrl: 'https://en.wikipedia.org/wiki/Cappadocia',
    ),
  ];

  static final places = [
    for (final entry in SummerPlace.all) _createPlace(entry),
  ];

  static Place _createPlace(SummerPlace entry) {
    for (final old in originalPlaces) {
      if (old.title == entry.title) return old;
    }

    return Place(
      id: -100 - SummerPlace.all.indexOf(entry),
      title: entry.title,
      description: entry.description,
      articleUrl: Uri.https(
        'en.wikipedia.org',
        '/wiki/${entry.title.replaceAll(' ', '_')}',
      ).toString(),
    );
  }

  @override
  Future<CatalogueResult> getAll({String query = ''}) async {
    if (fail) throw const NoConnectionException();

    final search = query.trim().toLowerCase();

    return CatalogueResult(
      places.where((place) {
        final metadata = SummerPlace.find(place.title);

        return place.title.toLowerCase().contains(search) ||
            (metadata?.country.toLowerCase().contains(search) ?? false) ||
            (metadata?.description.toLowerCase().contains(search) ?? false);
      }).toList(),
    );
  }

  @override
  Future<Place> getById(int id) async {
    if (fail) throw const NoConnectionException();

    for (final place in places) {
      if (place.id == id) return place;
    }

    throw const NotFoundException();
  }
}
