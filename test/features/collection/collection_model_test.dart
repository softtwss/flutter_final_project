import 'package:flutter_test/flutter_test.dart';
import 'package:wonderwall/features/catalogue/fake_catalogue_repository.dart';
import 'package:wonderwall/features/collection/fake_discovery_repository.dart';
import 'package:wonderwall/features/collection/collection_model.dart';
import 'package:wonderwall/core/api/api_exception.dart';

void main() {
  test('Collection loads saved discoveries', () async {
    final model = CollectionModel(
      FakeDiscoveryRepository(),
      FakeCatalogueRepository(),
    );

    addTearDown(model.dispose);

    await model.load();

    expect(model.entries, isNotEmpty);
    expect(model.loading, isFalse);
    expect(model.error, isNull);
  });

  test('Collection joins discovery with catalogue place', () async {
    final model = CollectionModel(
      FakeDiscoveryRepository(),
      FakeCatalogueRepository(),
    );

    addTearDown(model.dispose);

    await model.load();

    expect(model.entries.first.place, isNotNull);
    expect(model.entries.first.title, 'Socotra');
  });

  test('Saved place is recognized', () async {
    final model = CollectionModel(
      FakeDiscoveryRepository(),
      FakeCatalogueRepository(),
    );

    addTearDown(model.dispose);

    await model.load();

    expect(model.containsPlace(489570), isTrue);
  });

  test('Collection statistics match entries', () async {
    final model = CollectionModel(
      FakeDiscoveryRepository(),
      FakeCatalogueRepository(),
    );

    addTearDown(model.dispose);

    await model.load();

    expect(model.totalCount, model.entries.length);
    expect(model.visitedCount, 0);
  });

  test('Offline collection exposes connection error', () async {
    final model = CollectionModel(
      FakeDiscoveryRepository(fail: true),
      FakeCatalogueRepository(),
    );

    addTearDown(model.dispose);

    await model.load();

    expect(model.error, isA<NoConnectionException>());
    expect(model.loading, isFalse);
  });
}
