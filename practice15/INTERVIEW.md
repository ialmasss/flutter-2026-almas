# INTERVIEW.md — Practice 15

> **Draft.** The task asks for answers "in your own words, without opening the slides first".
> Read each answer, say it out loud, then rewrite it the way you would say it.
> The numbering of the 20 questions below is my reconstruction of the lecture's junior bank
> (only Q10 = watch/read/select and Q14 = JSON int vs double are confirmed by the practice text).
> **Check the list against the slides** and swap any question that differs.
>
> Format of every answer: **definition · where it lives in my code · one level deeper**, then stop.
> ⭐ = took longer than 40 s or started with "it depends" in the pair practice — rehearse again.
> (Stars are empty until you do the timed pair rounds.)

## Twenty questions

**1. StatelessWidget vs StatefulWidget**
A StatelessWidget is a pure function of its constructor arguments; a StatefulWidget keeps a separate `State` object that survives rebuilds.
In my form warm-up, `SignUpScreen` is stateful because it owns two `TextEditingController`s (`practice15/warmups/lib/warmup3/main.dart`), while every screen of the users app is stateless and reads state from provider.
The widget itself is still immutable and rebuilt cheaply — only the `State` lives on, which is why controllers go into `State`, never into `build`.

**2. What does `setState` actually do?**
It runs the callback and then marks the element dirty so `build` runs again on the next frame.
I use it nowhere in the users app on purpose — all shared state is in `ChangeNotifier`s like `UsersModel` (`lib/features/users/users_model.dart`).
It does not rebuild the whole screen, only that widget's subtree, and calling it after `dispose` throws — the classic "setState called after dispose" from a late `Future`.

**3. Widget lifecycle: initState, didChangeDependencies, build, dispose**
`initState` runs once when the State is created, `build` runs on every rebuild, `dispose` runs once when the State is removed for good.
In `warmup3/main.dart` the controllers are created as fields (once) and disposed in `dispose()`.
You cannot call `context.watch`/`Theme.of` in `initState` — inherited widgets are only safe from `didChangeDependencies` on.

**4. BuildContext**
A `BuildContext` is the element's position in the widget tree, used to look things up above it.
`context.watch<UsersModel>()` in `lib/features/users/users_screen.dart` finds the provider above `MaterialApp`.
A context from *below* a `Navigator` or `Scaffold` matters: `ScaffoldMessenger.of(context)` fails if the context belongs to the widget that creates the Scaffold — that is why `DevHostTile` grabs the messenger before the `await`.

**5. Keys — when do you need one?**
A key tells Flutter which element belongs to which widget when siblings of the same type move or are removed.
`GlobalKey<FormState>` in `warmup3/main.dart` lets me call `validate()` on the form from a button.
Without `ValueKey`s, reordering a list of stateful tiles keeps the state at the old position — the checkbox "jumps" to the wrong row.

**6. Hot reload vs hot restart**
Hot reload injects new code and rebuilds, keeping state; hot restart re-runs `main()` from zero.
In Practice 14 the About screen version only changed after a hot *restart*, and a `--dart-define` change needs a full re-run.
Hot reload cannot change `const` values, `main()`, or global initialisers — that is why `Env.host` never updates on reload.

**7. `const` constructors — why bother?**
A `const` widget is created once at compile time and shared, so Flutter can skip rebuilding it.
`flutter_lints` with `prefer_const_constructors` is on in `analysis_options.yaml`; `const Center(child: CircularProgressIndicator())` in `users_screen.dart` is one.
The win is that an identical `const` instance short-circuits the element update — it is not "faster code", it is less work per frame.

**8. Future and async/await**
A `Future` is a value that arrives later; `await` pauses the function until it completes without blocking the UI thread.
`UsersModel.load()` awaits `_repo.getAll()` and sets `loading` before and after.
Dart is single-threaded with an event loop: `await` gives the loop back, but heavy CPU work (parsing a huge JSON) still freezes frames — that needs `compute`/an isolate.

**9. Future vs Stream**
A Future gives one value (or error); a Stream gives many values over time.
The users list is a Future (`getAll()`), while `ChangeNotifier` itself works like a stream of "something changed" events.
A `StreamSubscription` must be cancelled in `dispose`, otherwise its callback keeps calling `setState` on a dead widget.

**10. provider: `watch` vs `read` vs `select`**
`watch` subscribes the widget and rebuilds it on every notify; `read` just gets the object once without subscribing; `select` subscribes to one derived value only.
In `warmup1/main.dart`: `context.watch<CounterModel>().count` in `build`, `context.read<CounterModel>().increment()` in `onPressed`.
`read` inside `build` is a bug (the screen never updates) and `watch` inside a callback throws; `select((UsersModel m) => m.loading)` would rebuild only when `loading` flips, not when the query changes.

**11. ChangeNotifier and `notifyListeners`**
`ChangeNotifier` is a class that keeps a list of listeners and calls them on `notifyListeners()`.
`UsersModel`, `SettingsModel`, `AuthModel` all extend it; `ChangeNotifierProvider` in `lib/main.dart` creates and disposes them.
Forgetting `notifyListeners()` after a field change is the most common "UI does not update" bug; calling it during `build` throws.

**12. Where does state live — setState vs provider?**
Local, one-widget state (a text field, an expanded tile) stays in `setState`; state shared by several screens goes into a model above them.
Dark mode is used by `MaterialApp` and Settings, so it lives in `SettingsModel` above `MaterialApp`.
If you lift everything into provider you get global spaghetti; if you keep shared state in `setState` you end up passing callbacks five levels down.

**13. How do you make an HTTP request safely?**
Build a `Uri`, send with `http.Client`, check the status code, decode JSON, and map every failure to your own exception type.
`ApiClient._send` in `lib/core/api/api_client.dart`: 10 s timeout, `SocketException` → `NoConnectionException`, 404 → `NotFoundException`.
The UI never sees `http` or `SocketException` — `tool/check_layers.sh` fails the build if `package:http` leaks outside `core/api` and repositories.

**14. JSON: `int` vs `double`**
`jsonDecode` turns `5` into an `int` and `5.0` into a `double`, so `json['x'] as double` crashes when the server sends a whole number.
In `lib/features/users/user.dart` `Geo.fromJson` gets `lat`/`lng` as *strings* and uses `double.parse`; for real numbers the safe form is `(json['x'] as num).toDouble()`.
On the web every number is a JS double, so the same code may pass in Chrome and throw `TypeError` on Android — `HttpUserRepository.getAll` catches `TypeError` and turns it into `BadResponseException`.

**15. `fromJson` / `toJson` and model classes**
A model class turns an untyped `Map<String, dynamic>` into a typed, immutable object, and back.
`User`, `Address`, `Geo` in `user.dart`, tested in `test/features/users/user_test.dart`.
The cast is the contract: a wrong type should fail *at the boundary* with a clear error, not three screens later as a `null`.

**16. Error handling: sealed exceptions**
A `sealed` class has a fixed set of subclasses known to the compiler, so a `switch` over it must be exhaustive.
`ApiException` in `lib/core/api/api_exception.dart` with `NoConnection`, `Timeout`, `NotFound`, `Unauthorized`, `Server`, `BadResponse`.
Adding a new subtype turns every incomplete `switch` into a compile error — the compiler finds the screens I forgot.

**17. Repository pattern and dependency injection**
A repository is an interface that hides where data comes from; DI means the model receives it through the constructor instead of creating it.
`UserRepository` interface, `HttpUserRepository` and `FakeUserRepository`; `UsersModel(repo)` in `main.dart` picks one by `Env.useFakes`.
That is why `flutter run --dart-define=USE_FAKES=true` works offline and why the model tests need no network.

**18. Local storage: shared_preferences vs secure storage vs files**
shared_preferences is a small key-value store for settings; secure storage uses Keystore/Keychain for secrets; files are for larger data.
Dark mode and the dev host in `SettingsModel` (shared_preferences), the token in `lib/core/storage/secure_store.dart` (flutter_secure_storage), the users list in `UsersCache`.
shared_preferences is plain XML on Android — anyone with a rooted phone or a backup can read it, so never put a token there.

**19. Testing: unit vs widget vs integration**
A unit test checks a function or class, a widget test pumps widgets in a fake environment, an integration test drives the real app on a device.
`test/features/users/users_model_test.dart` (unit, with `FakeUserRepository`) and `users_screen_test.dart` (widget: offline view → Retry → spinner).
Widget tests run in fake async time: a zero-delay fake finished before the first `pump()`, so the spinner was never seen — the fake needed a real delay and `tester.runAsync`.

**20. Release build: what changes vs debug?**
Release is AOT-compiled, without asserts and the debug banner, signed with your own key, and much smaller and faster.
`android/app/build.gradle.kts` (signingConfig from `key.properties`, `isMinifyEnabled = true`), host from `--dart-define-from-file=env/prod.json`.
The release manifest does not get INTERNET for free like debug does — forget it and the app is "offline forever" only on real phones.

## Recording notes (5 answers on the phone)

- Questions recorded: _ , _ , _ , _ , _
- Two things to change: 1) _____ 2) _____

---

## Three stories

> Also drafts — tell them out loud with a timer (< 90 s), then fix the words.
> The bug story below is a real bug from this repository (Practice 14).

### A bug in five beats

**Symptom.** After setting up Practice 14, `flutter test` was red: the widget test "shows the offline view and Retry" tapped Retry and expected a spinner, but found zero `CircularProgressIndicator`s — even though the button clearly called `load()`.

**Wrong first guess.** I thought `onRetry` was not wired, or that `loading` was never set to `true` in `UsersModel.load()`. Both were fine.

**What actually found it.** Reading the fake: `FakeUserRepository(fail: true)` has `delay: Duration.zero`. In a widget test time is fake, so the whole `load()` — set loading, await, set error — finished in microtasks *before* the first `pump()` drew a frame. The spinner existed for zero frames.

**The fix.** The test gives the fake a 100 ms delay, does the first load with `tester.runAsync`, then after the tap `pump()` shows the spinner and `pump(delay)` shows "No connection" again (`test/features/users/users_screen_test.dart`).

**The habit.** A fake with no delay hides every loading state — my fakes always get a small configurable delay, and a test that checks a loading state pumps *before* the work finishes.

### A design decision

**Decision:** the repository takes an `ApiClient` (which takes an `http.Client`) through its constructor, and `main.dart` is the only place that creates them.
**Alternative:** create `http.Client()` inside the repository, or call `http.get` straight from the screen.
**What it would have cost:** no `USE_FAKES` demo mode, no model tests without network, and `package:http` in widgets — `tool/check_layers.sh` exists exactly to stop that. With DI, swapping fake/real is one `const` switch on `Env.useFakes`.

### One thing I would do differently in Lab 2

I would set up the Android release pipeline in week one, not at the end: applicationId, my own signing key, `env/prod.json`, INTERNET in the main manifest. In Practice 14 several things only showed up when building a release (missing Gradle files, signing, the debug-only INTERNET permission). If the first build had been a signed release APK installed on a real phone, every later week would have been tested the way the user actually gets it.
