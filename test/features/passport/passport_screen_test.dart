import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:wonderwall/features/catalogue/fake_catalogue_repository.dart';
import 'package:wonderwall/features/collection/collection_model.dart';
import 'package:wonderwall/features/collection/fake_discovery_repository.dart';
import 'package:wonderwall/features/passport/passport_screen.dart';

void main() {
  testWidgets('Passport displays exploration progress', (tester) async {
    final model = CollectionModel(
      FakeDiscoveryRepository(),
      FakeCatalogueRepository(),
    );

    addTearDown(model.dispose);

    await model.load();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: model,
        child: const MaterialApp(home: PassportScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Explorer Passport'), findsWidgets);
    expect(find.text('Curious Explorer'), findsOneWidget);
    expect(find.text('1 / 5 wonders'), findsOneWidget);
  });
}
