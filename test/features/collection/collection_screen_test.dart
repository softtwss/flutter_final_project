import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';

import 'package:wonderwall/features/catalogue/fake_catalogue_repository.dart';
import 'package:wonderwall/features/collection/collection_model.dart';
import 'package:wonderwall/features/collection/collection_screen.dart';
import 'package:wonderwall/features/collection/fake_discovery_repository.dart';
import 'package:wonderwall/features/profile/settings_model.dart';

void main() {
  late FakeDiscoveryRepository repository;
  late CollectionModel model;
  late SettingsModel settings;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();

    repository = FakeDiscoveryRepository();
    model = CollectionModel(repository, FakeCatalogueRepository());
    settings = SettingsModel(SharedPreferencesAsync());
  });

  tearDown(() {
    model.dispose();
    settings.dispose();
  });

  Widget createScreen() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: model),
        ChangeNotifierProvider.value(value: settings),
      ],
      child: const MaterialApp(home: Scaffold(body: CollectionScreen())),
    );
  }

  testWidgets('Collection displays saved discoveries', (tester) async {
    await model.load();
    await tester.pumpWidget(createScreen());
    await tester.pumpAndSettle();

    expect(find.text('MY LITTLE WORLD'), findsOneWidget);
    expect(model.totalCount, 1);
    expect(find.text('Saved'), findsOneWidget);
  });

  testWidgets('Collection retries after connection failure', (tester) async {
    repository.fail = true;
    await model.load();

    await tester.pumpWidget(createScreen());
    await tester.pumpAndSettle();

    expect(find.text('Try again'), findsOneWidget);

    repository.fail = false;

    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();

    expect(find.text('Try again'), findsNothing);
    expect(model.totalCount, 1);
  });

  testWidgets('Collection displays empty state', (tester) async {
    await repository.delete('1');
    await model.load();

    await tester.pumpWidget(createScreen());
    await tester.pumpAndSettle();

    expect(find.text('No discoveries in this collection yet.'), findsOneWidget);
  });
}
