# Source-Code/

The **CivQuiz** Flutter application lives here (`com.example.civquiz`). All `flutter` commands run from this folder.

## Folder Structure (`lib/`)

```text
lib/
├── main.dart           # App entry point
├── app.dart            # Root MaterialApp and bottom navigation shell
├── core/               # App constants and shared configuration
├── theme/              # Material 3 light & dark themes
├── screens/            # UI screens (Home, Civic Guide, Quiz, Progress, Profile, etc.)
├── models/             # Domain data models
├── widgets/            # Reusable UI components (e.g., OfflineBadge)
├── services/           # Quiz logic and offline services
└── database/           # Local offline database helpers
```

## Commands

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
flutter run            # Android device / emulator
flutter build apk --release
```
