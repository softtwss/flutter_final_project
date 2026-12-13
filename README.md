# Wonderwall

### Endless Summer. Hidden Wonders.

Wonderwall is an educational Flutter application for discovering unusual natural and cultural landmarks and building a personal collection of meaningful places.

## Features

- Explore 48 curated destination entries.
- Search and filter places by category.
- Discover educational descriptions and photographs.
- Create, edit and delete personal discoveries.
- Discover a daily destination with Daily Escape.
- Find unexpected places with Surprise Me.
- Collect achievements in Explorer Passport.
- Test geographical knowledge with World Challenge.
- Keep personal memories in Travel Journal.
- View statistics in Explorer Insights.
- Customize the application with light and dark themes.

## Technology Stack

- Flutter and Dart
- Provider and ChangeNotifier
- Wikipedia MediaWiki API
- MockAPI REST API
- Flutter Secure Storage
- Shared Preferences
- Local file caching

## Architecture

Application screens display state and forward user actions.
ChangeNotifier models manage application state and business logic.
Repository interfaces separate business logic from data sources.
HTTP and fake repositories provide interchangeable implementations.
The core layer contains networking, storage, navigation and theme resources.

## Project Structure

    lib/
      core/
        api/
        navigation/
        storage/
        theme/
        widgets/
      features/
        auth/
        catalogue/
        collection/
        profile/
        discover/
        passport/
        challenge/
        journal/
        insights/
    test/
    assets/
    docs/
    env/
    tool/

## Getting Started

Requirements:

- Flutter SDK
- Dart SDK
- Android SDK for Android builds

Install dependencies:

    flutter pub get

Run with fake repositories:

    flutter run --dart-define=USE_FAKES=true

Run with real APIs:

    flutter run --dart-define-from-file=env/prod.json

## Demo Login

Email: explorer@example.com

Password: wonderwall123

Authentication is a demonstration feature, not a production identity service.

## Testing

Run automated tests:

    flutter test --concurrency=6

Run static analysis:

    flutter analyze

Check architecture boundaries:

    bash tool/check_layers.sh

Check formatting:

    dart format --output=none --set-exit-if-changed lib test

### Verified Test Results

- 97 automated tests passed.
- 0 failed tests.
- Execution time: 7.861 seconds.
- Flutter Analyze: No issues found.
- Architecture layer checker: Passed.

See [Test Summary](docs/testing/summary.md).

## Android Release

Configure a private Android release keystore and android/key.properties.

Build release APKs:

    flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols --dart-define-from-file=env/prod.json

Signing credentials must never be committed to Git.

## Offline Support

The application provides fake repositories for offline demonstrations.
Previously cached catalogue responses can be used after connection failures.
Personal collection operations require the configured backend in real API mode.

## Screenshots

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.03%20%281%29.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.03%20%282%29.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.03.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.04%20%281%29.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.04%20%282%29.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.04.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.05%20%281%29.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.05%20%282%29.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.05%20%283%29.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.05%20%284%29.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.05.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.06%20%281%29.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.06%20%282%29.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.17.06.jpeg" width="240">

<img src="docs/screenshots/WhatsApp%20Image%202026-12-13%20at%2009.21.36.jpeg" width="240">

## Documentation

- [Project Proposal](PROPOSAL.md)
- [Team Information](TEAM.md)
- [Architecture Decisions](docs/decisions.md)
- [Package Evaluation](docs/packages.md)
- [Debugging Trace](docs/trace.md)
- [Image Sources](docs/image_sources.json)
- [Changelog](CHANGELOG.md)

## Image Credits

Destination photographs are sourced from Wikimedia resources.
Available source and license metadata is recorded in docs/image_sources.json.
Image attribution and location accuracy require final verification.

## Author

Assiya Kengesbay

Kazakh-British Technical University

Mobile Development — 2026


## Releases

- [v1.0.0 — Initial Release](https://github.com/softtwss/flutter_final_project/releases/tag/v1.0.0)
- [v1.1.0 — Final Project](https://github.com/softtwss/flutter_final_project/releases/tag/v1.1.0)
