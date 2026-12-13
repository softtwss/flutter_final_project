# Architecture Decision Record

Project: Wonderwall

## ADR-01 — Flutter

Owner: Assiya Kengesbay

Decision: Use Flutter for application development.
Reason: A shared codebase supports multiple platforms.
Alternative: Separate native applications.

## ADR-02 — Provider

Owner: Assiya Kengesbay

Decision: Use Provider with ChangeNotifier.
Reason: Simple reactive state management and dependency injection.
Alternative: BLoC or Riverpod.

## ADR-03 — Feature-based Architecture

Owner: Assiya Kengesbay

Decision: Organize application code into core and feature folders.
Reason: Separation of responsibilities and easier maintenance.
Alternative: A single folder containing all application logic.

## ADR-04 — Centralized API Client

Owner: Assiya Kengesbay

Decision: Use a shared ApiClient.
Reason: Consistent HTTP requests, timeouts and error handling.
Alternative: Direct HTTP requests from screens.

## ADR-05 — Repository Pattern

Owner: Assiya Kengesbay

Decision: Define repository interfaces with HTTP and fake implementations.
Reason: Independent testing and interchangeable data sources.
Alternative: Direct API access from state models.

## ADR-06 — Wikipedia API

Owner: Assiya Kengesbay

Decision: Use MediaWiki as the public catalogue source.
Reason: Educational descriptions and geographical information.
Alternative: A manually maintained remote catalogue.

## ADR-07 — MockAPI

Owner: Assiya Kengesbay

Decision: Use MockAPI for discovery CRUD operations.
Reason: Simple REST backend for an educational prototype.
Alternative: Developing a separate backend server.
Limitation: MockAPI is not a production authentication service.

## ADR-08 — Secure Storage

Owner: Assiya Kengesbay

Decision: Store the demonstration session token in secure storage.
Reason: Avoid storing session tokens in ordinary preferences.
Alternative: Shared Preferences.

## ADR-09 — Shared Preferences

Owner: Assiya Kengesbay

Decision: Store theme and user preferences locally.
Reason: Lightweight persistence for non-sensitive settings.
Alternative: SQLite.

## ADR-10 — Catalogue Cache

Owner: Assiya Kengesbay

Decision: Cache successful catalogue responses.
Reason: Allow catalogue access during connection failures.
Alternative: Require an internet connection for every request.
Limitation: Web caching is in-memory rather than persistent.

## ADR-11 — Typed Exceptions

Owner: Assiya Kengesbay

Decision: Use structured API exception classes.
Reason: Display appropriate error messages and retry actions.
Alternative: Generic exception messages.

## ADR-12 — Local Images and Fonts

Owner: Assiya Kengesbay

Decision: Bundle selected photographs and fonts with the application.
Reason: Consistent appearance and reduced runtime network dependency.
Alternative: Download all visual resources at runtime.

## ADR-13 — Environment Configuration

Owner: Assiya Kengesbay

Decision: Centralize environment values in Env.
Reason: Separate fake and production API modes.
Alternative: Hardcoded configuration throughout the application.

## ADR-14 — Release Signing

Owner: Assiya Kengesbay

Decision: Use a dedicated Android release signing configuration.
Reason: Support signed application distribution.
Alternative: Debug signing.

## ADR-15 — Automated Testing

Owner: Assiya Kengesbay

Decision: Use unit tests, widget tests and fake repositories.
Reason: Verify application behavior without external API dependencies.
Alternative: Manual testing only.
