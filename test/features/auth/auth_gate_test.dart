import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';

import 'package:wonderwall/main.dart';
import 'package:wonderwall/core/storage/secure_store.dart';
import 'package:wonderwall/core/navigation/home_screen.dart';
import 'package:wonderwall/features/auth/auth_model.dart';
import 'package:wonderwall/features/auth/demo_auth_repository.dart';
import 'package:wonderwall/features/auth/login_screen.dart';
import 'package:wonderwall/features/catalogue/catalogue_repository.dart';
import 'package:wonderwall/features/catalogue/fake_catalogue_repository.dart';
import 'package:wonderwall/features/collection/discovery_repository.dart';
import 'package:wonderwall/features/collection/fake_discovery_repository.dart';
import 'package:wonderwall/features/profile/settings_model.dart';

class TestSecureStore extends SecureStore {
  String? token;

  @override
  Future<String?> readToken() async => token;

  @override
  Future<void> saveToken(String value) async {
    token = value;
  }

  @override
  Future<void> clearToken() async {
    token = null;
  }
}

void main() {
  late AuthModel auth;
  late TestSecureStore store;
  late SettingsModel settings;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();

    store = TestSecureStore();
    auth = AuthModel(DemoAuthRepository(), store);
    settings = SettingsModel(SharedPreferencesAsync());
  });

  Widget createApp() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: auth),
        ChangeNotifierProvider.value(value: settings),
        Provider<CatalogueRepository>(create: (_) => FakeCatalogueRepository()),
        Provider<DiscoveryRepository>(create: (_) => FakeDiscoveryRepository()),
      ],
      child: const WonderwallApp(),
    );
  }

  testWidgets('Signed-out user sees login screen', (tester) async {
    await tester.pumpWidget(createApp());
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
  });

  testWidgets('Restored session opens home screen', (tester) async {
    store.token = 'test-session';
    await auth.restoreSession();

    await tester.pumpWidget(createApp());
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);
  });

  testWidgets('Sign out returns user to login', (tester) async {
    store.token = 'test-session';
    await auth.restoreSession();

    await tester.pumpWidget(createApp());
    await tester.pumpAndSettle();

    await auth.signOut();
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
    expect(store.token, isNull);
  });
}
