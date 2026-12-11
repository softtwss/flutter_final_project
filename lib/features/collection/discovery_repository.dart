import 'discovery.dart';

abstract interface class DiscoveryRepository {
  Future<List<Discovery>> getAll();

  Future<Discovery> getById(String id);

  Future<Discovery> create(Discovery draft);

  Future<Discovery> update(Discovery discovery);

  Future<void> delete(String id);
}
