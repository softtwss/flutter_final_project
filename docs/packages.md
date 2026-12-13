# Wonderwall — Package Evaluation

## Runtime Dependencies

| Package | Version constraint | Purpose | Verdict |
|---|---|---|---|
| cupertino_icons | ^1.0.8 | Cupertino icon resources | Keep |
| provider | ^6.1.5+1 | State management and dependency injection | Keep |
| http | ^1.6.0 | REST API requests | Keep |
| flutter_secure_storage | ^11.2.0 | Secure session token storage | Keep |
| shared_preferences | ^2.5.6 | Persistent application preferences | Keep |
| path_provider | ^2.1.6 | Local application directories | Keep |
| image_picker | ^1.2.4 | Camera and gallery image selection | Keep |
| permission_handler | ^13.0.2 | Runtime permission management | Keep |
| url_launcher | ^6.3.3 | External Wikipedia links | Keep |
| package_info_plus | ^10.2.2 | Application version and build information | Keep |

## Development Dependencies

| Package | Version constraint | Purpose |
|---|---|---|
| flutter_test | Flutter SDK | Unit and widget testing |
| flutter_lints | ^6.0.0 | Static analysis rules |
| flutter_launcher_icons | ^0.14.4 | Application icon generation |
| flutter_native_splash | ^2.4.8 | Native splash screen generation |

## Removed Dependencies

### google_fonts

Replaced with locally bundled Manrope and Playfair Display fonts.

Reasons:

- Offline typography support.
- Consistent visual appearance.
- No runtime font download dependency.

## Selection Criteria

- Compatibility with Flutter.
- Maintenance and documentation.
- Platform support.
- Security and privacy.
- Testability.
- Minimal unnecessary dependencies.

## Dependency Management

pubspec.yaml defines dependency constraints.
pubspec.lock records resolved dependency versions.

Package publisher and release metadata require verification against pub.dev.

## Additional Testing Dependency

- shared_preferences_platform_interface
- Purpose: in-memory preferences implementation for widget tests.
- Verdict: Keep as a development-only dependency.
