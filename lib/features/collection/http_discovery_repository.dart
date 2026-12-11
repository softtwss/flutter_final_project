import 'package:wonderwall/core/env.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'discovery.dart';
import 'discovery_repository.dart';

class HttpDiscoveryRepository implements DiscoveryRepository {
  HttpDiscoveryRepository(this._api);

  final ApiClient _api;

  @override
  Future<List<Discovery>> getAll() async {
    final result = await _api.get(Env.collectionPath);

    try {
      return (result as List<dynamic>).map(_parse).toList();
    } on TypeError {
      throw const BadResponseException('Discoveries: expected a list');
    }
  }

  @override
  Future<Discovery> getById(String id) async {
    final result = await _api.get('${Env.collectionPath}/$id');

    return _parse(result);
  }

  @override
  Future<Discovery> create(Discovery draft) async {
    final result = await _api.post(
      Env.collectionPath,
      draft.toJson()..remove('id'),
    );

    return _parse(result);
  }

  @override
  Future<Discovery> update(Discovery discovery) async {
    final result = await _api.put(
      '${Env.collectionPath}/${discovery.id}',
      discovery.toJson(),
    );

    return _parse(result);
  }

  @override
  Future<void> delete(String id) {
    return _api.delete('${Env.collectionPath}/$id');
  }

  Discovery _parse(dynamic result) {
    try {
      return Discovery.fromJson(result as Map<String, dynamic>);
    } on TypeError {
      throw const BadResponseException('Discovery: invalid field type');
    } on FormatException {
      throw const BadResponseException('Discovery: invalid date');
    }
  }
}
