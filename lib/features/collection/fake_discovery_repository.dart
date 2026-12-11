import '../../core/api/api_exception.dart';
import 'discovery.dart';
import 'discovery_repository.dart';

class FakeDiscoveryRepository implements DiscoveryRepository {
  FakeDiscoveryRepository({this.fail = false});

  bool fail;

  int _nextId = 2;

  final List<Discovery> _items = [
    Discovery(
      id: '1',
      placeId: '489570',
      userId: 'user01',
      status: 'want_to_visit',
      rating: 5,
      notes: 'I dream of visiting Socotra Island.',
      createdAt: DateTime.utc(2026, 12, 5),
      plannedDate: DateTime(2027, 6, 15),
    ),
  ];

  void _checkConnection() {
    if (fail) throw const NoConnectionException();
  }

  @override
  Future<List<Discovery>> getAll() async {
    _checkConnection();
    return List.unmodifiable(_items);
  }

  @override
  Future<Discovery> getById(String id) async {
    _checkConnection();

    for (final item in _items) {
      if (item.id == id) return item;
    }

    throw const NotFoundException();
  }

  @override
  Future<Discovery> create(Discovery draft) async {
    _checkConnection();

    final saved = draft.copyWith(id: (_nextId++).toString());

    _items.add(saved);

    return saved;
  }

  @override
  Future<Discovery> update(Discovery discovery) async {
    _checkConnection();

    final index = _items.indexWhere((item) => item.id == discovery.id);

    if (index == -1) {
      throw const NotFoundException();
    }

    _items[index] = discovery;

    return discovery;
  }

  @override
  Future<void> delete(String id) async {
    _checkConnection();

    final index = _items.indexWhere((item) => item.id == id);

    if (index == -1) {
      throw const NotFoundException();
    }

    _items.removeAt(index);
  }
}
