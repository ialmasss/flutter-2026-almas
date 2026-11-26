# Practice 12 — NOTES

## Level 1 — Package verdicts
Format: publisher · last release · platforms · pub points · issues vs commits · dependencies · licence.
**Fill the ⟨…⟩ from the real pub.dev page before the defence** (version/date/points change).

1. **shared_preferences** — verified publisher flutter.dev · released ⟨month year⟩ · all six platforms · ⟨points⟩/160 · issues ⟨n⟩ open, commits recently ⟨yes/no⟩ · only federated platform packages · BSD-3.
2. **flutter_secure_storage** — publisher ⟨check: verified?⟩ · released ⟨month year⟩ · Android, iOS, macOS, Windows, Linux, web · ⟨points⟩/160 · issues ⟨n⟩ · federated platform packages · BSD-3.
3. **path_provider** — verified publisher flutter.dev · released ⟨month year⟩ · all six platforms · ⟨points⟩/160 · ⟨issues⟩ · federated platform packages · BSD-3.
4. **image_picker** — verified publisher flutter.dev · released ⟨month year⟩ · Android, iOS, web (+ desktop via cross_file/plugins) · ⟨points⟩/160 · ⟨issues⟩ · federated platform packages · BSD-3.
5. **permission_handler** — publisher ⟨check: baseflow.com verified?⟩ · released ⟨month year⟩ · Android, iOS, Windows, web · ⟨points⟩/160 · ⟨issues⟩ · platform packages · MIT.
6. **url_launcher** — verified publisher flutter.dev · released ⟨month year⟩ · all six platforms · ⟨points⟩/160 · ⟨issues⟩ · federated platform packages · BSD-3.

## Caret and pubspec.lock
- `http: ^1.2.0` accepts **>=1.2.0 <2.0.0** (1.2.1, 1.3.0, 1.9.9 …).
  It refuses **1.1.x and below** (older than the minimum) and **2.0.0+** (a major version may break the API).
- Resolved version of http in pubspec.lock: ⟨write the exact version from your pubspec.lock⟩.
- pubspec.lock is committed for an **app** so every teammate / CI build gets exactly the same
  versions (reproducible builds). For a *library* it is not committed, because the library must work with a range.
- `flutter pub outdated`: ⟨package⟩ could be newer (⟨current⟩ → ⟨latest⟩), not upgraded because ⟨major version / needs SDK bump / breaking API — decide on purpose, not automatically⟩.
- Break-on-purpose: `http: 1.2.0` (no caret) → lock pins exactly 1.2.0, `pub outdated` shows newer ones as "unavailable". Caret put back.

## Level 2 — Settings
Read in `main()` before `runApp`. If the read lived in `SettingsModel`'s constructor with default `false`,
the first frame would be light, then dark = a visible flash. `notifyListeners()` goes first so the UI never waits for the disk.

## Level 3 — Token
- `prefs.setString('token', …)` would put the token in **plain text**: Android `shared_prefs/*.xml` in the app folder,
  iOS a `.plist` (NSUserDefaults). Readable from a **backup**, with **root** / jailbreak, or over a **cable** (adb / device file access).
- `flutter_secure_storage` → Keychain (iOS) / Keystore-backed encryption (Android).
- Surprise 1 (iOS): Keychain items **can survive an uninstall** — after reinstall the old token may still be there.
- Surprise 2 (Android): if the user **removes the lock screen**, Keystore keys can be invalidated / wiped —
  the stored token becomes unreadable. `SecureStore.readToken()` catches that and returns null → user is simply signed out.
- Token is never printed; the debug "Copy token" button is behind `kDebugMode`.

## Level 4 — Offline
`getApplicationDocumentsDirectory()` = kept until uninstall. `getTemporaryDirectory()` = OS may delete it
(Settings → Storage → Clear cache wipes it) — the name is the promise.

## Level 5 — Permissions
**Android** (this exact sequence on the emulator): 1st request → system dialog → Don't allow → `denied`;
2nd request → dialog → Don't allow → (Android shows no more dialogs) → 3rd tap: no system dialog, status is `permanentlyDenied` → my own dialog → `openAppSettings()`.
**iOS**: the system dialog appears **once**. One "Don't Allow" → straight to `permanentlyDenied` (iOS never asks again); only Settings can change it.
The fourth Photos state is **`limited`** (user picked "Select Photos…"). ⟨check against the lecture slide if it names a different one⟩.
Break-on-purpose: `launchUrl(Uri.parse('kbtu.edu.kz'))` has no scheme → `false`, nothing opens; with `https://` the browser opens.

**Defence sentence:** handle the No; the feature keeps working without the photo.
