# Practice 13 Notes

## Level 2: Why Constructor Injection Matters
When `UsersModel` constructed its own `HttpUserRepository` inside the class, the **Arrange** step of the unit test (`final model = UsersModel(FakeUserRepository(fail: true));`) was impossible to write because there was no seam to inject a failing fake without touching the real network.

## Level 4: Extracted Widgets vs `_build...()` Methods
1. A separate `StatelessWidget` can be instantiated with `const` and owns its own `Element` / rebuild scope, whereas a `_buildHeader()` helper method re-executes every time the parent `build()` runs.
2. Extracted widgets appear as distinct nodes in Flutter DevTools (and "Track widget rebuilds") and can be pumped and tested in isolation with `pumpWidget`.

## Level 5: Stack Trace Reading & Diagnosis
```text
Unhandled Exception: type 'double' is not a subtype of type 'String' in type cast
#0      Geo.fromJson (package:users_api/features/users/user.dart:9:32)
#1      new Address.fromJson (package:users_api/features/users/user.dart:44:16)
#2      new User.fromJson (package:users_api/features/users/user.dart:78:20)
#3      HttpUserRepository.getAll.<anonymous closure> (package:users_api/features/users/user_repository.dart:36:31)
<asynchronous suspension>
#4      UsersModel.load (package:users_api/features/users/users_model.dart:44:22)
<asynchronous suspension>
```

* **Message:** `type 'double' is not a subtype of type 'String' in type cast`
* **First own frame:** `#0 Geo.fromJson (package:users_api/features/users/user.dart:9:32)` — line 9, column 32 (`json['lat'] as String`).
* **Call path:** `UsersModel.load` -> `<asynchronous suspension>` -> `HttpUserRepository.getAll` -> `User.fromJson` -> `Address.fromJson` -> `Geo.fromJson`.
* **Input data:** Field `address.geo.lat` on user #1 (`Leanne Graham`) arrived as numeric `-37.3159` (`double`) instead of `"-37.3159"` (`String`).
* **Architectural takeaway:** Frame `#0` (`Geo.fromJson`) was the right place to throw because the data model must strictly enforce its schema contract, and the wrong place to fix because translating external API contract violations into domain `BadResponseException` belongs in the repository boundary layer.
