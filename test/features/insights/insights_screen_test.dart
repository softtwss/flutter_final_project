import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:wonderwall/features/catalogue/fake_catalogue_repository.dart';
import 'package:wonderwall/features/collection/collection_model.dart';
import 'package:wonderwall/features/collection/fake_discovery_repository.dart';
import 'package:wonderwall/features/insights/insights_screen.dart';

void main() {
  testWidgets('Insights displays collection statistics', (tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 1000));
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
        child: const MaterialApp(home: InsightsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Explorer Insights'), findsOneWidget);
    expect(find.text('Saved wonders'), findsOneWidget);
    expect(find.text('Average rating'), findsOneWidget);
    expect(find.text('5.0'), findsOneWidget);
  });
}
