# Practice 14 — Ship It: что добавить в README.md

## Run / build (4 commands)
```bash
flutter run                                              # defaults (jsonplaceholder, ENV=local)
flutter run --dart-define=USE_FAKES=true                 # no network, fake repository
flutter run --dart-define-from-file=env/local.json       # local environment
flutter build apk --release --dart-define-from-file=env/prod.json
```
Release for a phone:
```bash
flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols --dart-define-from-file=env/prod.json
```

## Pre-release checklist
> ВАЖНО: 14 пунктов из лекции у меня нет. Ниже черновик из требований практики —
> сверьте с листом из лекции и замените формулировки/порядок на свои.

- [ ] 1. applicationId свой, reverse-domain (`kz.almas.users`) — build.gradle.kts
- [ ] 2. minSdk/targetSdk/versionCode/versionName берутся из `flutter.*`
- [ ] 3. version в pubspec поднят (1.0.1+2) — About показывает `1.0.1 (2)`
- [ ] 4. Подпись своим ключом, не debug — `keytool -printcert -jarfile ...`
- [ ] 5. `*.jks`, `key.properties` в .gitignore; в истории git их нет — `git log --all --diff-filter=A --name-only | grep -e jks -e key.properties`
- [ ] 6. Ключ сохранён вне ноутбука (место записано в NOTES.md)
- [ ] 7. `fromEnvironment` только в env.dart — `grep -rn fromEnvironment lib/`
- [ ] 8. Релиз собран с `--dart-define-from-file=env/prod.json` — About: `prod`
- [ ] 9. INTERNET в main AndroidManifest.xml
- [ ] 10. Иконка (adaptive) и имя приложения «Users»
- [ ] 11. Splash, включая Android 12
- [ ] 12. `--obfuscate --split-debug-info`, symbols заархивированы в releases/1.0.1+2/
- [ ] 13. APK установлен с файла на реальный телефон по мобильному интернету; offline-запуск; denied permission; поворот
- [ ] 14. `flutter analyze` 0, `dart format .`, `flutter test`, `tool/check_layers.sh` пусто; GitHub Release v1.0.1 с APK
