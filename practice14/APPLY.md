# Как применить (practice13/users_api)

1. Если папки `users_api/android` нет: в папке users_api выполните
   `flutter create --platforms=android --org kz.almas .`
   Затем **удалите** сгенерированную папку `android/app/src/main/kotlin/kz/almas/users_api`.
2. Скопируйте содержимое этой папки поверх users_api (с заменой файлов).
3. Удалите `test/fakes/fake_user_repository.dart` (теперь он в lib/features/users/).
4. `flutter pub get`, `flutter analyze`, `flutter test`.
5. Картинки в assets/icon и assets/splash → `dart run flutter_launcher_icons` и `dart run flutter_native_splash:create`.
6. Ключ: `keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload`,
   затем `android/key.properties` по образцу key.properties.example.
7. Корневой `.gitignore` и android/ в корне репо содержат маркеры конфликта (`<<<<<<< HEAD`) — исправьте.
