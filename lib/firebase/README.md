# Firebase Event Management (Student Reference)

Video: https://www.youtube.com/watch?v=LFlE8yV7lJY

This folder is a **simple** Firebase example for students.
It shows:

- Firebase Authentication (sign up + login)
- Cloud Firestore (users + events)
- StreamBuilder (live updates)

UI is kept minimal on purpose.

---

## Files (name = purpose + Firebase feature)

| File | What it does |
|------|----------------|
| `user_model_firestore.dart` | Simple user model for Firestore `users` collection |
| `event_model_firestore.dart` | Simple event model for Firestore `events` collection |
| `auth_login_firebase_auth.dart` | Login screen + Firebase Auth login code |
| `auth_signup_firebase_auth.dart` | Sign-up screen + Firebase Auth create account + save user in Firestore |
| `events_home_firestore_streambuilder.dart` | Events screen + Firestore create/join + StreamBuilder list |

There are **no separate services / repositories**.
Models are simple. Auth and Firestore calls are written in the same screen files.

---

## App Flow (very simple)

1. From the main app Home screen, tap **Firebase Events**.
2. Home button checks Firebase Auth:
   - If **logged in** → open Events home
   - If **not logged in** → open Login
3. On **Sign Up**:
   - Firebase Auth creates the account (email + password)
   - App also saves a document in Firestore `users/{uid}`
4. On **Login**:
   - Firebase Auth signs the user in
   - Then opens Events home
5. On the **Events** screen:
   - User can create an event
   - Event is saved in Firestore `events` collection
   - `joinedUserIds` is a list of user uids inside the event document
   - Creator is added to `joinedUserIds` automatically
6. User can **Join** an event:
   - App updates that event and adds current uid into `joinedUserIds`
7. Three tabs:
   - **All** → every event
   - **Created** → events created by current user
   - **Joined** → events where current uid is inside `joinedUserIds`
8. Lists update live using **StreamBuilder** + Firestore `.snapshots()`.

---

## Firestore Data Shape

### Collection: `users`

```text
users/{uid}
  uid: string
  email: string
  name: string
```

### Collection: `events`

```text
events/{eventId}
  title: string
  description: string
  createdByUid: string
  createdByEmail: string
  joinedUserIds: [uid1, uid2, ...]   // list of joined users
  createdAt: string (ISO date)
```

---

## Where StreamBuilder is used

`events_home_firestore_streambuilder.dart`
- Stream: `FirebaseFirestore.instance.collection('events').snapshots()`
- Purpose: auto refresh event lists when data changes

---

## How to open this demo

1. Make sure Firebase is set up in this project (`firebase_options.dart`, Auth + Firestore enabled).
2. Run the app.
3. On Home screen tap **Firebase Events**.
4. Sign up / login, create events, join events, and watch the lists update live.

---

## Learning tips

- Start from the Home button check in `lib/home.dart` (`_openFirebaseEvents`).
- Then open login / signup files to see Firebase Auth calls.
- Then open the events file to see Firestore create, join (`arrayUnion`), and StreamBuilder.
