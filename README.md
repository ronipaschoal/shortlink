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

## Design Decisions

- **Strict layering** (`view → view_model → repository → service → core/network`, interfaces only): each layer is independently mockable in unit tests via `mocktail`, with no real `Dio` or `SharedPreferences` needed anywhere below the layer under test.
- **GetIt + optional constructor params** (e.g. `ShortenLinkViewModel({IShortenLinkRepository? repository})`, falling back to `Dependencies.resolve<T>()`): production call sites stay a bare no-arg constructor, while tests get a direct seam to inject mocks — no DI container and no test-only constructors.
- **Repository as a thin pass-through**: it exists purely to decouple the view-model from the service/network layer. The view-model only ever depends on the repository interface, so the service implementation — or even the transport — can change without touching the view-model or its tests.
- **`ServiceResult<T>` non-throwing service contract**: every service call returns a typed `({T? data, String? error})` instead of throwing, so callers destructure and branch on `error`/`data` instead of reaching for `try`/`catch`. This gives every service exactly one error-handling shape and makes it structurally impossible for a call site to silently skip handling a failure — the compiler forces every caller to look at the result.
- **Centralized `Endpoints`**: API URLs live in one place, separate from `Dio`'s configuration. This keeps `Dio` setup purely about HTTP behavior (timeouts, headers) and makes every endpoint easy to find and change.
- **Unbounded local history**: history is kept in full, deduplicated by alias, with no arbitrary cap — the user shouldn't lose access to a previously shortened link just because more were created since.
- **Design tokens + shared `SlScaffold`**: a single source of truth for colors, spacing, and the screen shell, so a screen can't silently drift from the design system by hardcoding a `Color(...)` or a raw spacing value.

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
