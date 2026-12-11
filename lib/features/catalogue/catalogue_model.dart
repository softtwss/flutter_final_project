import 'summer_place.dart';

import 'package:flutter/foundation.dart';

import '../../core/api/api_exception.dart';
import 'catalogue_repository.dart';
import 'place.dart';

class CatalogueModel extends ChangeNotifier {
  CatalogueModel(this._repository);

  final CatalogueRepository _repository;

  List<Place> _items = [];
  bool _loading = false;
  bool _fromCache = false;
  bool _disposed = false;
  ApiException? _error;
  String _query = '';
  int _requestId = 0;

  List<Place> get items => List.unmodifiable(_items);
  bool get loading => _loading;
  bool get fromCache => _fromCache;
  ApiException? get error => _error;
  String get query => _query;

  String _category = 'All';

  String get category => _category;

  List<Place> get filteredItems {
    if (_category == 'All') return items;

    return List.unmodifiable(
      _items.where(
        (place) => SummerPlace.find(place.title)?.category == _category,
      ),
    );
  }

  void selectCategory(String value) {
    if (!SummerPlace.categories.contains(value)) return;
    if (_category == value) return;

    _category = value;
    notifyListeners();
  }

  Place? get featuredPlace {
    final available = filteredItems;
    if (available.isEmpty) return null;
    return available.first;
  }

  Future<void> load({String? query}) async {
    if (_disposed) return;

    _query = query ?? _query;
    if (query != null) _category = 'All';
    final requestId = ++_requestId;

    _loading = true;
    _error = null;
    _fromCache = false;
    notifyListeners();

    try {
      final result = await _repository.getAll(query: _query);

      if (_disposed || requestId != _requestId) return;

      _items = result.items;
      _fromCache = result.fromCache;
    } on ApiException catch (error) {
      if (_disposed || requestId != _requestId) return;

      _error = error;
      _items = [];
    } finally {
      if (!_disposed && requestId == _requestId) {
        _loading = false;
        notifyListeners();
      }
    }
  }

  Future<Place> getById(int id) {
    return _repository.getById(id);
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
