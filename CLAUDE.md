# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
flutter pub get                     # install dependencies
flutter analyze                     # static analysis (uses flutter_lints via analysis_options.yaml)
flutter test                        # run all tests
flutter test test/path/to/file.dart # run a single test file
flutter test --plain-name "some test name"  # run tests matching a name
flutter run -d macos                # run the app (also: -d chrome, -d <ios-simulator-id>; see `flutter devices`)
```

There is no CI config, formatter script, or build script beyond the standard Flutter toolchain.

## Architecture

`shortlink` is a URL-shortener client hitting the public API at `https://url-shortener-server.onrender.com/api/alias` (base URL configured in `lib/core/di/dependencies.dart`). It has two screens: shortening a URL (with local history) and looking up a short alias's original URL.

**Layering** (strict, each layer depends only on the interface below it):
`view` (widgets) → `view_model` (Cubit) → `repository` → `service` → `core/network` (HTTP client)

- **DI**: `lib/core/di/dependencies.dart` is a `sealed class Dependencies` wrapping a single `GetIt` instance. `Dependencies.registerInstances()` is called once in `main()` and wires the whole chain: `Dio` → `IHttpClient` (`DioHttpClient`) → `IShortenLinkService`/`IShortcutHistoryService` → `IShortenLinkRepository`. Everything is registered against an interface (`abstract interface class I...`), never a concrete type — this is what makes the layers independently mockable.
- **Feature module layout**: each screen lives under `lib/pages/<feature>/` split into `view/` (the `StatefulWidget` page) and `view_model/` (a `flutter_bloc` `Cubit`). The Cubit's state classes live in a second file joined via `part`/`part of` (e.g. `shorten_link_view_model.dart` + `shorten_link_state.dart`), with one abstract base state and `Initial`/`Loading`/`Success`/`Error` subclasses. `lib/pages/shorten_link/` is the existing examples — copy this pattern exactly for a new screen.
- **Cubit constructors** take their dependency as an optional named constructor parameter that falls back to `Dependencies.resolve<T>()` when omitted (e.g. `ShortenLinkViewModel({IShortenLinkRepository? repository, ...})`). This is the seam tests use to inject mocks — production code always calls the no-arg constructor.
- **Repository vs. service**: the repository (`lib/repositories/<feature>/`) is a thin pass-through to the service (`lib/services/<feature>/`) — the split exists so the view-model layer never talks to a service or `IHttpClient` directly. DTOs for a feature's API responses/requests live in `lib/repositories/<feature>/dtos/` with `fromJson`/`toJson`.
- **`IHttpClient`** (`lib/core/network/`) wraps `dio` behind `get`/`post`/`put`/`delete` returning a generic `HttpResponse<T>`. Never call `dio` directly outside `DioHttpClient`.
- **Service error contract**: services never throw. A method that returns data returns `lib/core/utils/service_result.dart`'s `ServiceResult<T> = ({T? data, String? error})` (see `ShortenLinkResult`, `ShortcutHistoryResult`); a void-returning method (e.g. `saveEntry`, `clearHistory`) returns `Future<String?>` — `null` on success, a display-ready message on failure. Implementations catch internally and convert exceptions to the `error` field. Repositories and view-models never wrap these calls in `try`/`catch` — they destructure the result (`final (:data, :error) = await ...`) and branch on `error`/`data`.
- **Design tokens**: `lib/ui/tokens/sl_color.dart` (`SlColors`) and `sl_spacing.dart` (`SlSpacing`) are the only source of colors/spacing values — don't hardcode `Color(...)` or raw doubles in widgets. `lib/ui/widgets/sl_scaffold.dart` (`SlScaffold`) is the shared screen shell (title, actions, body padding) and should wrap every screen instead of a bare `Scaffold`.
- **Local persistence**: `IShortcutHistoryService` (`lib/services/shortcut_history/`) stores all shortened links in `shared_preferences` as JSON, keyed by alias (newest first, duplicates by alias replaced rather than duplicated).

## Testing conventions

- `test/` mirrors `lib/`'s directory structure.
- Mocking uses `mocktail` (no code generation) — mock the interface (`IShortenLinkRepository`, `IShortcutHistoryService`, `IHttpClient`, etc.), never a concrete class.
- Service/repository methods that return a `ServiceResult<T>` are stubbed with the record literal directly, e.g. `when(() => service.shortenLink(any())).thenAnswer((_) async => (data: dto, error: null))` — don't `thenThrow`, since these methods never throw by contract.
- When asserting a Cubit's emitted state sequence, use `expectLater(cubit.stream, emitsInOrder([...]))` *before* calling the method under test, then `await` both the method call and the expectation together. Manually collecting into a list via `cubit.stream.listen()` and asserting immediately after `await` is racy — the listener's microtask isn't guaranteed to have run yet.
- Model classes like `ShortcutEntry` and the DTOs don't override `==`, so comparing two independently-constructed instances with `expect(a, b)` compares identity, not fields — assert individual fields instead (or capture the exact instance).
- Widget tests that pump a page needing DI (e.g. `ShortenLinkPage`, which creates its Cubit via the no-arg constructor internally) must `GetIt.instance.reset()` in `setUp` and manually `registerLazySingleton` mocked interfaces before pumping — don't call `Dependencies.registerInstances()` in tests, since that wires a real `Dio`/`SharedPreferences`.
