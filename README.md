# TaskFlow

A local-first task manager for organising tasks into colour-coded categories.
Built as a portfolio project to demonstrate a production-oriented Flutter
architecture, state management and local persistence.

## Features

- Create, edit and delete categories with a selected colour.
- Create, edit, complete and delete tasks.
- Filter tasks by all, completed and pending states.
- Persist categories and tasks locally with SQLite.
- Switch between light and dark themes; the selected theme is restored at launch.
- Validate form fields and cover core behaviour with unit, repository and widget tests.

## Tech stack

- **Flutter / Dart** — cross-platform UI.
- **flutter_bloc / bloc** — presentation state management.
- **Drift + SQLite** — typed local database and repositories.
- **GetIt** — dependency injection.
- **HydratedBloc** — persisted theme preference.
- **Mocktail + bloc_test** — unit and widget testing.

## Architecture

The application separates domain models and repository contracts from their Drift
implementations. Features own their BLoCs and UI, while shared widgets and app
configuration live outside feature modules.

```text
lib/
├── config/       # routing and theme
├── core/         # shared primitives
├── data/         # Drift database, mappers and repository implementations
├── domain/       # models and repository contracts
├── features/     # category and task flows
├── shared/       # reusable UI components
└── di/           # dependency registration
```

## Getting started

```bash
flutter pub get
flutter run
```

To verify the project:

```bash
flutter analyze
flutter test
```

## Platforms

Android, iOS, web, macOS, Windows and Linux.
