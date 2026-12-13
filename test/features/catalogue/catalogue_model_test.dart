import 'package:flutter_test/flutter_test.dart';
import 'package:wonderwall/features/catalogue/catalogue_model.dart';
import 'package:wonderwall/features/catalogue/fake_catalogue_repository.dart';

void main() {
  test('Catalogue loads all 48 places', () async {
    final model = CatalogueModel(FakeCatalogueRepository());
    addTearDown(model.dispose);

    await model.load();

    expect(model.items.length, 48);
    expect(model.loading, isFalse);
    expect(model.error, isNull);
  });

  test('Search returns matching places', () async {
    final model = CatalogueModel(FakeCatalogueRepository());
    addTearDown(model.dispose);

    await model.load(query: 'Socotra');

    expect(model.items, isNotEmpty);
    expect(model.items.any((place) => place.title == 'Socotra'), isTrue);
  });

  test('Unknown search returns empty list', () async {
    final model = CatalogueModel(FakeCatalogueRepository());
    addTearDown(model.dispose);

    await model.load(query: 'xyznonexistent123');

    expect(model.items, isEmpty);
    expect(model.error, isNull);
  });

  test('Category filters catalogue', () async {
    final model = CatalogueModel(FakeCatalogueRepository());
    addTearDown(model.dispose);

    await model.load();
    model.selectCategory('Secret Shores');

    expect(model.filteredItems, isNotEmpty);
    expect(model.filteredItems.length, lessThan(48));
  });

  test('All category restores catalogue', () async {
    final model = CatalogueModel(FakeCatalogueRepository());
    addTearDown(model.dispose);

    await model.load();
    model.selectCategory('Secret Shores');
    model.selectCategory('All');

    expect(model.filteredItems.length, 48);
  });
}
