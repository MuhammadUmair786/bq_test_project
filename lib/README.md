# Flutter Lessons — Student Curriculum

Numbered folders under `lib/`. Teach in order. Open demos from the app **Home** screen (`home.dart`).

Dart-only lessons (no UI) live in [`../dart_programming/`](../dart_programming/).

## How to run

```bash
flutter run
```

Then tap the lesson buttons on **Home** in numerical order.

## Lessons

| # | Folder | Topics | Open on Home |
|---|--------|--------|--------------|
| 01 | `01_ui_basics/` | Column/Row alignment, `mainAxisSize`, Expanded vs Flexible, Container & Stack | Layout Alignment · Expanded vs Flexible · Container & Stack |
| 02 | `02_important_widgets/` | ListTile, Wrap, Asset vs Network images, GestureDetector, InkWell, buttons, reusable `UserCard` | ListTile & Wrap · Images · Gestures & Buttons |
| 03 | `03_stateless_stateful/` | Stateless vs Stateful, `setState`, widget lifecycle | Settings · Lifecycle Demo |
| 04 | `04_navigation_basics/` | `Navigator.push` / `pop` only — **no data** | Push / Pop (no data) |
| 05 | `05_navigation_with_data/` | Pass data via constructor (gallery → detail) | Product Gallery → Detail |
| 06 | `06_forms/` | `TextEditingController`, `Form`, validators | Registration · Validation |
| 07 | `07_lists/` | `ListView` + `setState` list (uses `UserCard` from 02) | User List |
| 08 | `08_builders/` | `Builder`, `FutureBuilder`, `StatefulBuilder` | Builders |
| 09 | `09_local_storage/` | SharedPreferences, GetStorage | Shared Preferences · Get Storage |
| 10 | `10_setstate_mini_app/` | Small multi-screen app with `setState` (Tasbeeh) | Tasbeeh (setState) |
| 11 | `11_provider/` | Provider / `ChangeNotifier` (Tasbeeh + Smart Home) | Tasbeeh with Provider · Smart Home |
| 12 | `12_api_integration/` | HTTP API calls | API Integration |
| 13 | `13_firebase/` | Auth + Firestore StreamBuilder | Firebase Auth / Events |

## Teaching tip

Do **04 → 05** before deep `setState` projects that navigate with arguments. Students should know push/pop and constructor params first.

## Root files

| File | Role |
|------|------|
| `main.dart` | App entry, `MultiProvider`, `MaterialApp` |
| `home.dart` | Numbered curriculum menu |
| `firebase_options.dart` | FlutterFire config (keep at root) |
| `test.dart` | Scratch / ad-hoc experiments (not a lesson) |
