import 'catalogue_result.dart';
import 'place.dart';

abstract interface class CatalogueRepository {
  Future<CatalogueResult> getAll({String query = ''});

  Future<Place> getById(int id);
}
