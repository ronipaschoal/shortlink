# shortlink

Flutter client app for a URL shortener, consuming the public API at `https://url-shortener-server.onrender.com/api/alias`.

## Features

- Shorten a URL and view the generated link.
- Local history of the shortened links (persisted with `shared_preferences`), with an option to copy each link and to clear the history.

## Stack

- Flutter / Dart
- `flutter_bloc` (Cubit) for state management
- `get_it` for dependency injection
- `dio` for HTTP calls
- `shared_preferences` for local persistence

## Architecture

The project follows a strict `view → view_model (Cubit) → repository → service → core/network` layering, with each layer depending only on interfaces (`abstract interface class`) from the layer below, registered via `GetIt` in `lib/core/di/dependencies.dart`. Each screen lives in `lib/pages/<feature>/`, split into `view/` and `view_model/`. Full architecture details and code conventions are in [`CLAUDE.md`](CLAUDE.md).

## Running

```bash
flutter pub get
flutter run
```

## Tests

```bash
flutter analyze
flutter test
flutter test --coverage   # generates coverage/lcov.info
```

The `test/` folder mirrors the `lib/` structure — each file's test lives at the same relative path, suffixed with `_test.dart`.
