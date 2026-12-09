# Users — a Flutter REST client

A small Android app that shows a directory of users from a REST API and keeps working offline with the last loaded list.

| ![list](docs/list.png) | ![offline](docs/offline.png) |
|---|---|

## Run it
```
flutter pub get
flutter run --dart-define=USE_FAKES=true        # no network needed
flutter run --dart-define-from-file=env/prod.json
```
Release APK (arm64): see **Releases** → v1.0.1 — install on any Android phone.

## Architecture (five lines)
- `features/<name>/` — screen, ChangeNotifier, repository, per feature (`users`, `auth`, `settings`, `profile`)
- `core/api/` — ApiClient: Uri.https, 10 s timeout, sealed ApiException
- repositories behind interfaces; fakes for tests and demo mode (`USE_FAKES`)
- storage: shared_preferences (settings), secure storage (token), in-memory cache for the users list
- `flutter test`: 10 tests — models, JSON parsing, error mapping, one widget test

## Decisions
- Provider above `MaterialApp`, one `ChangeNotifier` per feature; widgets never import `package:http` (`tool/check_layers.sh`).
- The host is baked in at build time (`lib/core/env.dart`); a debug-only switch in Settings overrides it for testers.
- Release is signed with my own upload key; `key.properties` and `*.jks` are gitignored and never committed.

## Team
| Area | Owner | Reviewer |
|---|---|---|
| [users list + offline cache] | [name] | [name] |
| [auth + secure storage] | [name] | [name] |
| [settings + release] | [name] | [name] |
