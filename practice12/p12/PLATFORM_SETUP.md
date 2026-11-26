# Platform setup

## 1. Packages (one command)
flutter pub add shared_preferences flutter_secure_storage path_provider image_picker permission_handler url_launcher path

(`path` is used in profile_screen.dart. `http` and `provider` are already in from Practice 11.)

## 2. android/app/src/main/AndroidManifest.xml
Inside <manifest>, before <application>:

    <uses-permission android:name="android.permission.CAMERA" />

    <queries>
      <intent>
        <action android:name="android.intent.action.VIEW" />
        <data android:scheme="https" />
      </intent>
      <intent>
        <action android:name="android.intent.action.VIEW" />
        <data android:scheme="tel" />
      </intent>
      <intent>
        <action android:name="android.intent.action.SENDTO" />
        <data android:scheme="mailto" />
      </intent>
    </queries>

Also needed (Practice 11 should already have it): <uses-permission android:name="android.permission.INTERNET" />
In <application ...> add android:allowBackup="false" (so the token is not in backups).

## 3. android/app/build.gradle(.kts)
flutter_secure_storage needs minSdk >= 23:  minSdk = 23   (or flutter.minSdkVersion if already >= 23)

## 4. ios/Runner/Info.plist
    <key>NSCameraUsageDescription</key>
    <string>We use the camera so you can take your profile photo.</string>
    <key>NSPhotoLibraryUsageDescription</key>
    <string>We use your photo library so you can choose your profile photo.</string>
    <key>LSApplicationQueriesSchemes</key>
    <array><string>https</string><string>tel</string><string>mailto</string></array>

For permission_handler on iOS, in ios/Podfile post_install add:
    config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] ||= ['$(inherited)', 'PERMISSION_CAMERA=1']

## 5. analysis_options.yaml
    include: package:flutter_lints/flutter.yaml
    linter:
      rules:
        unawaited_futures: true

## 6. Checks
flutter analyze        # No issues found!
dart format .
grep -rn "package:http" lib   # only main.dart and core/network/api_client.dart
