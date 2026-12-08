# Practice 14 Notes (черновик — проверьте и перепишите своими словами)

## Level 1: 1.0.0+1
- `1.0.0` = versionName: его читают люди (About, страница в магазине).
- `+1` = versionCode (buildNumber): его читает магазин; целое число, должно строго расти.
- На каждой загрузке обязательно меняется `+N`; `1.0.0` — по смыслу релиза.

## Level 2: ключ
- Ключ хранится: <ГДЕ ЛЕЖИТ БЭКАП — без пароля>.
- Если бы ключ и applicationId попали в git: любой мог бы подписать своё приложение вашим ключом
  и выдать его за обновление вашего; потерянный/утёкший ключ не заменить.
- Play App Signing: Google держит настоящий ключ подписи, у вас только upload-ключ,
  его можно сбросить через поддержку.
- Вычистить файл из истории: `git filter-repo --path <file> --invalidate-paths` (или
  `git filter-branch --index-filter 'git rm --cached --ignore-unmatch <file>' -- --all`),
  затем `git push --force`. Утёкший ключ всё равно считать скомпрометированным.
- keytool -printcert output: <ВСТАВЬТЕ ВЫВОД>

## Level 3: dev-переключатель хоста
- `fromEnvironment` — константа времени компиляции, после сборки не меняется;
  тестеру нужно менять хост на уже собранном приложении, значит нужно хранилище (shared_preferences).
- В release он не должен быть виден: это обход продакшен-хоста и инструмент для подмены сервера.
  Под `if (kDebugMode)` код вырезается из release.

## Level 5
- Размер: debug APK = <MB>, release arm64 = <MB>.
- Без symbols в стек-трейсе обфусцированные имена вроде `a.b.c`/`package:users_api/...:123` без смысла.
  Расшифровка: `flutter symbolize -i crash.txt -d build/symbols/app.android-arm64.symbols`
- .aab собран: `flutter build appbundle --release --dart-define-from-file=env/prod.json`;
  установить напрямую нельзя — это формат для магазина, из него Google делает APK.
