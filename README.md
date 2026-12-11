# Smart Campus App (Flutter)

Final project starter implementing the required Mobile Computing components:
Flutter UI/navigation, Firebase Authentication, Firestore profile, Realtime Database announcements, Hive offline schedule, SharedPreferences settings, and a REST weather API.

## 1. Prerequisites
- Flutter SDK installed and available (or use your full flutter.bat path)
- Android Studio/VS Code and an emulator or Chrome
- A Firebase account/project
- OpenWeatherMap API key (optional until testing the weather screen)

## 2. Install packages
```bash
flutter pub get
```

## 3. Configure Firebase
1. Create a project at https://console.firebase.google.com/
2. Add your Android app (use the applicationId shown in `android/app/build.gradle` or `build.gradle.kts`).
3. Enable Authentication > Sign-in method > Email/Password.
4. Create a Cloud Firestore database.
5. Create Realtime Database.
6. Install FlutterFire CLI (one-time):
   `dart pub global activate flutterfire_cli`
7. Configure from the project root:
   `flutterfire configure`
8. This generates `lib/firebase_options.dart`. Replace the placeholder file in this starter with the generated file.
9. Run `flutter pub get` again.

### Suggested Firestore rules for a student project
Use authenticated user ownership for user documents. Review rules before public deployment:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }
  }
}
```

### Realtime Database structure
Add data in Firebase Console > Realtime Database:
```json
{
  "announcements": {
    "announcement1": {
      "title": "Welcome",
      "body": "Welcome to the campus",
      "timestamp": 1795600000000
    }
  }
}
```
Realtime Database rules (signed-in users can read and write announcements):
```json
{
  "rules": {
    "announcements": {
      ".read": "auth != null",
      ".write": "auth != null"
    }
  }
}
```

## 4. Weather API
Create a free key at https://openweathermap.org/api. The key is not stored in the source code; it is passed at run time with `--dart-define`:
```bash
flutter run --dart-define=OWM_KEY=your_key
```
The app reads it with `String.fromEnvironment('OWM_KEY')` in `lib/services/weather_service.dart`. Without the define the weather screen shows a clear "key is missing" message. The example requests weather for Alexandria. Change the city if needed.

## 5. Run
```bash
flutter run --dart-define=OWM_KEY=your_key
```

## 6. Features
- Register/login/logout with Firebase Authentication
- Profile document created on registration and editable
- Live announcements stream, with in-app add/edit/delete for signed-in users
- Add/edit/delete class schedule stored locally with Hive
- Dark mode saved with SharedPreferences
- Weather data fetched with HTTP and parsed into a Dart model

## 7. Demonstration checklist
- Register a new user and show the Firestore `users/{uid}` document.
- Log out and log in.
- Add/edit/delete schedule items.
- Enable Airplane Mode and confirm schedule still appears.
- Add an announcement in Realtime Database and show it update in the app.
- Change Dark Mode, restart, and confirm it persists.
- Show weather loading and successful API response (after adding a key).

## Notes
Firebase configuration and the weather API key are intentionally not included. They belong to your own accounts. Never commit secrets or real student credentials.
