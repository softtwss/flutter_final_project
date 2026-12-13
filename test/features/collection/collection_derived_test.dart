import 'package:flutter_test/flutter_test.dart';

import 'package:wonderwall/features/catalogue/fake_catalogue_repository.dart';
import 'package:wonderwall/features/collection/collection_model.dart';
import 'package:wonderwall/features/collection/fake_discovery_repository.dart';

void main() {
  late CollectionModel model;

  setUp(() async {
    model = CollectionModel(
      FakeDiscoveryRepository(),
      FakeCatalogueRepository(),
    );

    await model.load();
  });

  tearDown(() {
    model.dispose();
  });

  test('All discoveries filter returns saved entries', () {
    expect(model.entriesForFilter('All discoveries').length, 1);
  });

  test('Want to visit filter returns matching entries', () {
    expect(model.entriesForFilter('Want to visit').length, 1);
  });

  test('Visited filter excludes unvisited entries', () {
    expect(model.entriesForFilter('Visited'), isEmpty);
  });

  test('Journal includes entries with personal notes', () {
    expect(model.journalEntries.length, 1);
    expect(model.journalEntries.first.title, 'Socotra');
  });

  test('Journal entries cannot be modified externally', () {
    expect(() => model.journalEntries.clear(), throwsUnsupportedError);
  });
}
