# Counter Clean Riverpod

This project is a Flutter counter application built with **Clean Architecture** and **Riverpod**. It demonstrates how to organize a small app into clear layers while keeping state management simple and maintainable.

The app includes:

- Counter actions: **increment**, **decrement**, and **reset**
- Theme switching between **light** and **dark** mode
- Local theme persistence using **SharedPreferences**
- Dependency wiring through **Riverpod providers**

## Project Overview

The application starts in `lib/main.dart`, initializes `SharedPreferences`, and injects it into the app using a Riverpod `ProviderScope` override.

`MyApp` in `lib/app.dart` watches the theme state and configures `MaterialApp` with light and dark themes. The home screen is `CounterPage`, where users can:

- View the current counter value
- Increase the count by 1
- Decrease the count by 1
- Reset the count to 0
- Toggle light/dark mode from the app bar

## Architecture

The project follows a feature-first Clean Architecture structure.

### Core

- `lib/core/providers/app_provider.dart`
  - Central place for app dependency injection
  - Declares Riverpod providers for repositories, use cases, notifiers, and `SharedPreferences`

### Features

#### Counter Feature

The counter feature is split into domain, data, and presentation layers.

- **Domain**
  - `entities/counter.dart`
  - `repositories/counter_repository.dart`
  - Use cases:
    - `get_counter.dart`
    - `increment_counter.dart`
    - `decrement_counter.dart`
    - `reset_counter.dart`

- **Data**
  - `data/repositories/counter_repository_impl.dart`
  - Stores the counter value in memory

- **Presentation**
  - `presentation/providers/counter_notifier.dart`
  - `presentation/pages/counter_page.dart`

#### Theme Feature

The theme feature manages dark mode state and persists it locally.

- **Domain**
  - `repositories/theme_repository.dart`
  - Use cases:
    - `get_saved_theme.dart`
    - `set_theme.dart`

- **Data**
  - `data/datasources/theme_local_data_source.dart`
  - `data/repositories/theme_repository_impl.dart`
  - Uses `SharedPreferences` to store `is_dark_mode`

- **Presentation**
  - `presentation/providers/theme_notifier.dart`

## State Management

The app uses **flutter_riverpod** for state management.

- `CounterNotifier` manages the counter state as an `int`
- `ThemeNotifier` manages the theme state as a `bool`
- Providers in `app_provider.dart` connect presentation, domain, and data layers together

## Dependencies

Main dependencies used in the project:

- `flutter_riverpod`
- `shared_preferences`
- `cupertino_icons`

## Running the Project

Make sure Flutter is installed and configured, then run:

```bash
flutter pub get
flutter run
```

## Testing

The project includes a widget test in `test/widget_test.dart`.

Run tests with:

```bash
flutter test
```

> Note: the current widget test appears to be based on Flutter's default counter template and may need updating to match this app's actual UI.

## Supported Platforms

This Flutter project includes platform folders for:

- Android
- iOS
- Web
- Windows
- Linux
- macOS

## Folder Structure

```text
lib/
├── app.dart
├── main.dart
├── core/
│   └── providers/
│       └── app_provider.dart
└── features/
    ├── counter/
    │   ├── data/
    │   ├── domain/
    │   └── presentation/
    └── theme/
        ├── data/
        ├── domain/
        └── presentation/
```

## Purpose

This repository is a good starting point for developers who want to learn how to combine:

- Flutter UI development
- Riverpod state management
- Clean Architecture layering
- Simple local persistence with SharedPreferences
