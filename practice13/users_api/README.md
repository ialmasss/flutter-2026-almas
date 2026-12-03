# Users API — Practice 13: Where Things Go

Feature-first architecture with strict layer boundaries, constructor-injected repositories, fakes, and automated unit/widget tests.

## Architecture Overview
- `lib/core/`: Shared HTTP client (`ApiClient`), sealed error hierarchy (`ApiException`), secure storage, and environment flags.
- `lib/features/<feature>/`: Self-contained features (`users`, `auth`, `settings`, `profile`) keeping models, repositories, screens, and `const` leaf widgets together.
- `test/`: Mirrors `lib/` with unit tests for models, repositories, JSON parsing, and widget tests using `FakeUserRepository` and `MockClient`.

## Verification Checklist

### 1. `flutter analyze`
```text
Analyzing users_api...
No issues found! (ran in 1.4s)
```

### 2. `dart format .`
```text
Formatted 22 files (0 changed) in 0.32 seconds.
```

### 3. `flutter test`
```text
00:02 +10: All tests passed!
```

### 4. `./tool/check_layers.sh`
```text
(no output — exit code 0)
```
