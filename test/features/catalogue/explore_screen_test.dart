import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:wonderwall/features/catalogue/catalogue_model.dart';
import 'package:wonderwall/features/catalogue/explore_screen.dart';
import 'package:wonderwall/features/catalogue/fake_catalogue_repository.dart';

void main() {
  late FakeCatalogueRepository repository;
  late CatalogueModel model;

  setUp(() {
    repository = FakeCatalogueRepository();
    model = CatalogueModel(repository);
  });

  tearDown(() {
    model.dispose();
  });

  Widget createScreen() {
    return ChangeNotifierProvider.value(
      value: model,
      child: const MaterialApp(home: Scaffold(body: ExploreScreen())),
    );
  }

  testWidgets('Explore displays catalogue and search', (tester) async {
    await model.load();
    await tester.pumpWidget(createScreen());
    await tester.pumpAndSettle();

    expect(find.text('WONDERWALL'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(model.items.length, 48);
  });

  testWidgets('Explore displays offline error and retries', (tester) async {
    repository.fail = true;
    await model.load();

    await tester.pumpWidget(createScreen());
    await tester.pumpAndSettle();

    expect(find.text('Try again'), findsOneWidget);

    repository.fail = false;

    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.text('Try again'), findsNothing);
    expect(find.byType(TextField), findsOneWidget);
    expect(model.items.length, 48);
  });
}
