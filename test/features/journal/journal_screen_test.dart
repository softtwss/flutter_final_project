import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:wonderwall/features/catalogue/fake_catalogue_repository.dart';
import 'package:wonderwall/features/collection/collection_model.dart';
import 'package:wonderwall/features/collection/fake_discovery_repository.dart';
import 'package:wonderwall/features/journal/journal_screen.dart';

void main() {
  testWidgets('Journal displays saved memories', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final model = CollectionModel(
      FakeDiscoveryRepository(),
      FakeCatalogueRepository(),
    );

    addTearDown(model.dispose);

    await model.load();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: model,
        child: const MaterialApp(home: JournalScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Travel Journal'), findsOneWidget);
    expect(find.text('Socotra'), findsNWidgets(2));
    expect(find.text('I dream of visiting Socotra Island.'), findsOneWidget);
  });
}
