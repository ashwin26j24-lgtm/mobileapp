# Source-Code/

The **CivQuiz** Flutter application lives here (`com.example.civquiz`). All `flutter` commands run from this folder.

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
flutter run            # Android device / emulator
flutter build apk --release
```

## Offline-First Setup

- App name: `CivQuiz`
- Package ID: `com.example.civquiz`
- Local storage dependency: `shared_preferences`
- Main Android manifest requests no `INTERNET` permission.
