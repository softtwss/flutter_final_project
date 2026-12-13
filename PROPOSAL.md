# Wonderwall — Project Proposal

## Approval Status

Approved by the course instructor.

## Project Name

Wonderwall — Endless Summer. Hidden Wonders.

## Project Idea

Wonderwall is an educational mobile application that helps users discover unusual natural and cultural landmarks around the world and create personal collections of places.

## Target Audience

People interested in geography, nature, culture and virtual exploration.

## Main Features

- Explore a catalogue of hidden wonders.
- Search places and filter them by category.
- View photographs and educational descriptions.
- Create, update and delete personal discoveries.
- Manage a personal profile and application settings.
- Discover a daily destination.
- Explore random destinations.
- Collect passport achievements.
- Play a geography challenge.
- Keep a personal discovery journal.
- View exploration statistics.

## Main Screens

1. Login
2. Explore
3. Place Details
4. Collection
5. Discovery Form
6. Profile
7. Settings
8. About
9. Explorer Passport
10. Geography Challenge
11. Journal
12. Explorer Insights

## Technologies

- Flutter and Dart
- Provider and ChangeNotifier
- Wikipedia MediaWiki API
- MockAPI REST API
- Flutter Secure Storage
- Shared Preferences
- Local file storage
- Git and GitHub

## Data Sources

Wikipedia API provides information about geographical and cultural landmarks.

MockAPI provides CRUD operations for personal discoveries.

## Risks and Mitigation

| Risk | Mitigation |
|---|---|
| Network failure | Cached catalogue, fake repositories and retry states |
| Invalid API response | Typed models and structured exception handling |
| Exposure of credentials | Secure storage and ignored signing files |
| Missing photographs | Local assets and fallback placeholders |

## Expected Result

A responsive Flutter application with educational content, personal collections, offline catalogue support, automated tests and a signed Android release.

## Scope

The application extends the Lab 2 foundation with additional exploration features for the Final Project.

## Data Models

### Public Catalogue

Place:
- id: int
- title: String
- description: String
- articleUrl: String
- thumbnail: Thumbnail?
- imageName: String?

Thumbnail:
- source: String
- width: int
- height: int

### Personal Collection

Discovery:
- id: String
- placeId: String
- userId: String
- status: String
- rating: double
- notes: String
- createdAt: DateTime
- plannedDate: DateTime?
- visitedDate: DateTime?

## Local Storage and Device Features

- Secure Storage: demonstration session token.
- Shared Preferences: theme, default filter and avatar path.
- Local files: catalogue cache and profile photographs.
- Camera and gallery: profile image selection.

## Screen States

Data-driven screens support loading, success, empty
and error states where applicable.

## Feature Ownership

All features are maintained by Assiya Kengesbay.
See TEAM.md for detailed responsibilities.
