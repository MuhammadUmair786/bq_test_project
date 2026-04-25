# Firebase Flutter Demo
**Complete coverage of:** Auth · Firestore CRUD · Storage · Real-time Streams

---

## Project Structure

```
lib/
├── main.dart                          # Firebase.initializeApp + MultiProvider
├── firebase_options.dart              # ← REPLACE with FlutterFire CLI output
│
├── models/
│   └── note_model.dart               # Firestore doc model (toMap / fromDoc)
│
├── services/
│   ├── auth_service.dart             # signIn, signUp, signOut, updateProfile…
│   ├── firestore_service.dart        # addDoc, getDocs, updateDoc, deleteDoc, stream
│   └── storage_service.dart         # uploadBytesResumable, getDownloadURL, listAll
│
├── screens/
│   ├── auth_wrapper.dart             # StreamBuilder on authStateChanges → routes
│   ├── login_screen.dart             # signInWithEmailAndPassword
│   ├── signup_screen.dart            # createUserWithEmailAndPassword
│   ├── home_screen.dart              # BottomNavigationBar (4 tabs)
│   ├── firestore_crud_screen.dart    # Add / Read / Update / Delete docs
│   ├── firestore_stream_screen.dart  # Live StreamBuilder on .snapshots()
│   ├── storage_screen.dart           # Upload + progress + listAll + getURL + delete
│   └── profile_screen.dart          # User object + updateProfile + signOut
│
└── widgets/
    └── firebase_badge.dart           # Reusable label widget
```

---

## Setup (Step by Step)

### 1. Create Firebase project
Go to https://console.firebase.google.com → New project

### 2. Enable services in Firebase console
- **Authentication** → Sign-in method → Enable Email/Password
- **Firestore Database** → Create database → Start in test mode
- **Storage** → Get started → Start in test mode

### 3. Add your app (Android)
- Firebase console → Project settings → Add app → Android
- Package name: `com.example.firebase_flutter_demo`
- Download `google-services.json` → place in `android/app/`

### 4. Add your app (iOS)
- Firebase console → Project settings → Add app → iOS
- Bundle ID: `com.example.firebaseFlutterDemo`
- Download `GoogleService-Info.plist` → place in `ios/Runner/`

### 5. Generate firebase_options.dart (recommended)
```bash
dart pub global activate flutterfire_cli
firebase login
flutterfire configure
```
This overwrites `lib/firebase_options.dart` with real keys.

### 6. android/build.gradle
```groovy
dependencies {
  classpath 'com.google.gms:google-services:4.4.1'
}
```

### 7. android/app/build.gradle
```groovy
apply plugin: 'com.google.gms.google-services'

android {
  defaultConfig {
    minSdk 21        // Firebase requires min SDK 21
  }
}
```

### 8. Run
```bash
flutter pub get
flutter run
```

---

## Firestore Security Rules (production)
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /notes/{noteId} {
      // Only the owner can read/write their own notes
      allow read, write: if request.auth != null
                         && request.auth.uid == resource.data.userId;
      allow create: if request.auth != null
                    && request.auth.uid == request.resource.data.userId;
    }
  }
}
```

## Storage Security Rules (production)
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /uploads/{userId}/{allPaths=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

---

## Key Concepts Covered

| Feature | Method | Screen |
|---|---|---|
| Sign in | `signInWithEmailAndPassword` | LoginScreen |
| Sign up | `createUserWithEmailAndPassword` | SignupScreen |
| Auth routing | `authStateChanges` stream | AuthWrapper |
| Create doc | `addDoc(collection(db, 'notes'), data)` | FirestoreCRUDScreen |
| Read docs | `getDocs(query)` | FirestoreCRUDScreen |
| Update doc | `updateDoc(doc(db,'notes',id), changes)` | FirestoreCRUDScreen |
| Delete doc | `deleteDoc(doc(db,'notes',id))` | FirestoreCRUDScreen |
| Real-time | `.snapshots()` + `StreamBuilder` | FirestoreStreamScreen |
| Upload | `uploadBytesResumable(ref, file)` | StorageScreen |
| Progress | `task.snapshotEvents.listen(...)` | StorageScreen |
| Download URL | `getDownloadURL(ref)` | StorageScreen |
| List files | `listAll(ref)` | StorageScreen |
| Delete file | `ref.delete()` | StorageScreen |
| User profile | `updateDisplayName`, `sendEmailVerification` | ProfileScreen |
