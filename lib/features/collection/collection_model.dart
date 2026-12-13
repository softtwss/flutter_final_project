import 'discovery_status.dart';

import 'package:flutter/foundation.dart';

import '../../core/api/api_exception.dart';
import '../catalogue/catalogue_repository.dart';
import 'discovery.dart';
import 'discovery_entry.dart';
import 'discovery_repository.dart';

class CollectionModel extends ChangeNotifier {
  CollectionModel(this._repository, this._catalogueRepository);

  final DiscoveryRepository _repository;
  final CatalogueRepository _catalogueRepository;

  List<DiscoveryEntry> _entries = [];
  bool _loading = false;
  bool _saving = false;
  bool _disposed = false;
  ApiException? _error;
  int _requestId = 0;

  List<DiscoveryEntry> get entries => List.unmodifiable(_entries);

  bool get loading => _loading;
  bool get saving => _saving;
  ApiException? get error => _error;

  int get totalCount => _entries.length;

  int get visitedCount =>
      _entries.where((entry) => entry.discovery.isVisited).length;

  int get planningCount =>
      _entries.where((entry) => entry.discovery.status == 'planning').length;

  List<DiscoveryEntry> entriesForFilter(String filter) {
    return List.unmodifiable(
      entries.where((entry) {
        return filter == 'All discoveries' ||
            DiscoveryStatus.fromValue(entry.discovery.status).label == filter;
      }),
    );
  }

  List<DiscoveryEntry> get journalEntries {
    final result =
        entries.where((entry) {
          return entry.discovery.notes.trim().isNotEmpty ||
              entry.discovery.isVisited;
        }).toList()..sort(
          (a, b) => b.discovery.createdAt.compareTo(a.discovery.createdAt),
        );

    return List.unmodifiable(result);
  }

  bool containsPlace(int placeId) {
    return _entries.any(
      (entry) => entry.discovery.placeId == placeId.toString(),
    );
  }

  Future<DiscoveryEntry> _join(Discovery discovery) async {
    final id = int.tryParse(discovery.placeId);

    if (id == null) {
      throw const BadResponseException('Discovery: invalid placeId');
    }

    try {
      final place = await _catalogueRepository.getById(id);

      return DiscoveryEntry(discovery: discovery, place: place);
    } on NotFoundException {
      return DiscoveryEntry(discovery: discovery);
    }
  }

  Future<void> load() async {
    if (_disposed) return;

    final requestId = ++_requestId;
    _loading = true;
    _error = null;
    _notify();

    try {
      final items = await _repository.getAll();

      final entries = await Future.wait(
        items.where((item) => item.userId == 'user01').map(_join),
      );

      if (_disposed || requestId != _requestId) return;

      _entries = entries;
    } on ApiException catch (error) {
      if (_disposed || requestId != _requestId) return;

      _error = error;
      _entries = [];
    } finally {
      if (!_disposed && requestId == _requestId) {
        _loading = false;
        _notify();
      }
    }
  }

  Future<Discovery?> save(Discovery discovery) async {
    if (_saving || _disposed) return null;

    _saving = true;
    _error = null;
    _notify();

    try {
      final saved = discovery.id.isEmpty
          ? await _repository.create(discovery)
          : await _repository.update(discovery);

      await load();
      return saved;
    } on ApiException catch (error) {
      _error = error;
      return null;
    } finally {
      _saving = false;
      _notify();
    }
  }

  Future<bool> delete(String id) async {
    if (_saving || _disposed) return false;

    _saving = true;
    _error = null;
    _notify();

    try {
      await _repository.delete(id);

      _entries.removeWhere((entry) => entry.discovery.id == id);

      return true;
    } on ApiException catch (error) {
      _error = error;
      return false;
    } finally {
      _saving = false;
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
