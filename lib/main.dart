import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/api/api_client.dart';
import 'core/env.dart';
import 'core/navigation/app_routes.dart';
import 'core/navigation/home_screen.dart';
import 'core/storage/catalogue_cache.dart';
import 'core/storage/secure_store.dart';
import 'core/theme/app_theme.dart';

import 'features/auth/auth_model.dart';
import 'features/auth/demo_auth_repository.dart';
import 'features/auth/login_screen.dart';

import 'features/catalogue/catalogue_model.dart';
import 'features/catalogue/catalogue_repository.dart';
import 'features/catalogue/fake_catalogue_repository.dart';
import 'features/catalogue/http_catalogue_repository.dart';
import 'features/catalogue/place.dart';
import 'features/catalogue/place_details_screen.dart';

import 'features/collection/collection_model.dart';
import 'features/collection/discovery_repository.dart';
import 'features/collection/discovery_entry.dart';
import 'features/collection/discovery_form_screen.dart';
import 'features/collection/fake_discovery_repository.dart';
import 'features/collection/http_discovery_repository.dart';

import 'features/profile/settings_model.dart';
import 'features/profile/settings_screen.dart';
import 'features/profile/about_screen.dart';

import 'features/passport/passport_screen.dart';
import 'features/journal/journal_screen.dart';
import 'features/insights/insights_screen.dart';
import 'features/challenge/challenge_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final secureStore = SecureStore();

  final settings = SettingsModel(SharedPreferencesAsync());

  final auth = AuthModel(DemoAuthRepository(), secureStore);

  await settings.load();
  await auth.restoreSession();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider.value(value: auth),
        Provider<ApiClient>(
          create: (_) => ApiClient.create(
            host: Env.catalogueHost,
            secureStore: secureStore,
          ),
          dispose: (_, client) => client.close(),
        ),
        Provider<CatalogueRepository>(
          create: (context) => Env.useFakes
              ? FakeCatalogueRepository()
              : HttpCatalogueRepository(
                  context.read<ApiClient>(),
                  CatalogueCache(),
                ),
        ),
        Provider<CollectionApiClient>(
          create: (_) => CollectionApiClient(
            ApiClient.create(
              host: Env.collectionHost,
              secureStore: secureStore,
              onUnauthorized: auth.signOut,
            ),
          ),
          dispose: (_, value) => value.client.close(),
        ),
        Provider<DiscoveryRepository>(
          create: (context) => Env.useFakes
              ? FakeDiscoveryRepository()
              : HttpDiscoveryRepository(
                  context.read<CollectionApiClient>().client,
                ),
        ),
      ],
      child: const WonderwallApp(),
    ),
  );
}

class WonderwallApp extends StatelessWidget {
  const WonderwallApp({super.key});

  @override
  Widget build(BuildContext context) {
    final signedIn = context.select<AuthModel, bool>((model) => model.signedIn);

    final darkMode = context.select<SettingsModel, bool>(
      (model) => model.darkMode,
    );

    return MultiProvider(
      key: ValueKey(signedIn),
      providers: [
        ChangeNotifierProvider(
          create: (context) {
            final model = CatalogueModel(context.read<CatalogueRepository>());

            if (signedIn) unawaited(model.load());

            return model;
          },
        ),
        ChangeNotifierProvider(
          create: (context) {
            final model = CollectionModel(
              context.read<DiscoveryRepository>(),
              context.read<CatalogueRepository>(),
            );

            if (signedIn) unawaited(model.load());

            return model;
          },
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Wonderwall',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
        home: signedIn ? const HomeScreen() : const LoginScreen(),
        onGenerateRoute: (settings) => _generateRoute(settings, signedIn),
      ),
    );
  }

  Route<dynamic> _generateRoute(RouteSettings settings, bool signedIn) {
    Widget screen;

    if (!signedIn) {
      screen = const LoginScreen();
    } else {
      switch (settings.name) {
        case AppRoutes.home:
          screen = const HomeScreen();

        case AppRoutes.details:
          final argument = settings.arguments;

          screen = argument is Place
              ? PlaceDetailsScreen(place: argument)
              : const HomeScreen();

        case AppRoutes.discoveryForm:
          final argument = settings.arguments;

          if (argument is Place) {
            screen = DiscoveryFormScreen(place: argument);
          } else if (argument is DiscoveryEntry) {
            screen = DiscoveryFormScreen(
              place: argument.place,
              existing: argument.discovery,
            );
          } else {
            screen = const HomeScreen();
          }

        case AppRoutes.settings:
          screen = const SettingsScreen();

        case AppRoutes.about:
          screen = const AboutScreen();

        case AppRoutes.passport:
          screen = const PassportScreen();

        case AppRoutes.journal:
          screen = const JournalScreen();

        case AppRoutes.insights:
          screen = const InsightsScreen();

        case AppRoutes.challenge:
          screen = const ChallengeScreen();

        default:
          screen = const HomeScreen();
      }
    }

    return MaterialPageRoute(settings: settings, builder: (_) => screen);
  }
}

class CollectionApiClient {
  const CollectionApiClient(this.client);

  final ApiClient client;
}
