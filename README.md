# SMS Flutter (local-only)

This project is a minimal local SMS app built with Flutter.

Key points:
- Local storage using Hive
- Send and receive SMS via `telephony` package
- Permission handling via `permission_handler`
- No backend or login

Files of interest:
- `lib/main.dart` - app entry and init
- `lib/models` - `message.dart`, `conversation.dart`
- `lib/services` - `storage_service.dart`, `sms_service.dart`
- `lib/screens` - UI screens
- `lib/widgets` - UI widgets

Android notes:
- You must add SMS and RECEIVE_SMS permissions in `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.SEND_SMS" />
<uses-permission android:name="android.permission.RECEIVE_SMS" />
<uses-permission android:name="android.permission.READ_SMS" />
```

- `telephony` requires additional setup for background listeners. See the package docs.

Run:

```powershell
flutter pub get
flutter run -d <android-device>
```
