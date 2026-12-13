import 'package:flutter_test/flutter_test.dart';
import 'package:wonderwall/features/collection/discovery.dart';
import 'package:wonderwall/features/collection/fake_discovery_repository.dart';
import 'package:wonderwall/core/api/api_exception.dart';

void main() {
  late FakeDiscoveryRepository repository;

  Discovery draft() => Discovery(
    id: '',
    placeId: '489570',
    userId: 'user01',
    status: 'want_to_visit',
    rating: 4,
    notes: 'Summer memories',
    createdAt: DateTime(2026, 12, 11),
  );

  setUp(() {
    repository = FakeDiscoveryRepository();
  });

  test('Read all discoveries', () async {
    expect(await repository.getAll(), isNotEmpty);
  });

  test('Create assigns ID', () async {
    final saved = await repository.create(draft());
    expect(saved.id, isNotEmpty);
  });

  test('Read discovery by ID', () async {
    final saved = await repository.create(draft());
    final found = await repository.getById(saved.id);
    expect(found.id, saved.id);
  });

  test('Update discovery', () async {
    final saved = await repository.create(draft());
    final updated = await repository.update(
      saved.copyWith(notes: 'Updated', rating: 5),
    );
    expect(updated.notes, 'Updated');
    expect(updated.rating, 5);
  });

  test('Delete discovery', () async {
    final saved = await repository.create(draft());
    await repository.delete(saved.id);
    final items = await repository.getAll();
    expect(items.any((item) => item.id == saved.id), isFalse);
  });

  test('Unknown ID returns NotFoundException', () async {
    await expectLater(
      repository.getById('unknown'),
      throwsA(isA<NotFoundException>()),
    );
  });

  test('Offline repository returns connection error', () async {
    final offline = FakeDiscoveryRepository(fail: true);
    await expectLater(offline.getAll(), throwsA(isA<NoConnectionException>()));
  });
}
