

# Flutter Repository Practice

A Flutter learning project focused on application architecture, persistent local storage, dependency injection, asynchronous programming, and reactive state management using Riverpod.

The project implements a notes management system with CRUD operations, input validation, and automated testing.

## Features

- Create, retrieve, update, and delete notes.
- Persistent local storage using Sembast.
- Input validation for empty and whitespace-only titles.
- Dependency injection using Riverpod.
- Reactive state management using AsyncNotifier.
- Automated testing with isolated in-memory databases.

## Technology Stack

| Technology | Purpose |
| Flutter | Application framework |
| Dart | Programming language |
| Riverpod | State management and dependency injection |
| Sembast | Persistent NoSQL database |
| Path Provider | Application storage directory access |
| Flutter Test | Automated testing |

## Architecture

The project separates data access, business logic, and state management into distinct responsibilities.


### Repository Layer

Handles database operations and converts stored records into strongly typed Dart objects.

### Service Layer

Enforces business rules and validates note titles before creation and modification.

### State Management Layer

Uses Riverpod's AsyncNotifier to manage asynchronous state, expose CRUD operations, and refresh data after successful changes.

### Dependency Injection

Riverpod providers manage dependencies between the database, repository, service, and notifier. Provider overrides enable isolated testing with an in-memory database.

## Project Structure

```text
lib/
└── repository_practice/
    ├── note.dart
    ├── note_database.dart
    ├── note_repository.dart
    ├── note_service.dart
    ├── note_providers.dart
    ├── note_notifier.dart
    └── repository_demo.dart

test/
└── note_providers_test.dart
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK included with Flutter
- Git
- A compatible development environment

### Clone the repository

```bash
git clone https://github.com/Anirudhv7/repository_practice.git
cd repository_practice
```

### Install dependencies

```bash
flutter pub get
```

### Run the repository demonstration on Windows

```bash
flutter run -d windows -t lib/repository_practice/repository_demo.dart
```

The demonstration uses terminal output to inspect database operations and persistent storage.

## Testing

Run the repository, service, and notifier tests:

```bash
flutter test test/note_providers_test.dart
```

Run static analysis:

```bash
flutter analyze
```


## Concepts Practised

- Repository design pattern
- Singleton pattern and its trade-offs
- Constructor-based dependency injection
- Separation of concerns
- Asynchronous programming with Future, async, and await
- Persistent local storage
- Database record serialization and reconstruction
- Riverpod FutureProvider and AsyncNotifierProvider
- Provider invalidation and state refresh
- Provider overrides
- Automated testing and resource cleanup

## Additional Exercises

The repository also includes Dart exercises covering JSON serialization, deserialization, and model implementation.

## Project Status

The core data-access and state-management exercises are complete. Persistent storage has been verified across application restarts.

This project focuses on architecture and data management rather than a complete user-facing notes application.

