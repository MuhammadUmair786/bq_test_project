/// Lesson 07 — Null Safety (?, !, ??)
/// Run: dart run dart_programming/07_null_safety.dart

void main() {
  print('=== Null Safety ===\n');

  // ---------- Nullable type (?) ----------
  // Adding ? allows the variable to hold its value OR null
  // Example: String? name;  → can be "Alice" or null
  print('--- Nullable (?) ---');
  String? name;
  print('name: $name'); // null

  name = 'Alice';
  print('name: $name');

  name = null;
  print('name: $name');

  // Without ?:  String name = null;  would NOT compile

  // ---------- Bang operator (!) ----------
  // "I am 100% sure this is not null"
  // WARNING: if it IS null → app crashes
  print('\n--- Bang (!) ---');
  String? maybeTitle = 'Dart Lesson';
  String title = maybeTitle!; // safe here — we know it is not null
  print('title: $title');

  // Safer: check first — Dart then promotes the type (no ! needed)
  String? maybeCity = 'Lahore';
  if (maybeCity != null) {
    print('city length: ${maybeCity.length}');
  }

  // Do NOT uncomment — this would crash:
  // String? oops;
  // print(oops!);

  // ---------- Null-aware (??) ----------
  // fallback / default if left side is null
  // Example: print(name ?? "Guest");
  print('\n--- Null-aware (??) ---');
  String? userName;
  print(userName ?? 'Guest'); // Guest

  userName = 'Bilal';
  print(userName ?? 'Guest'); // Bilal

  int? optionalAge;
  int age = optionalAge ?? 0;
  print('age: $age');

  // ??= assigns only when currently null
  print('\n--- ??= (assign if null) ---');
  String? nickname;
  nickname ??= 'Player1';
  print(nickname); // Player1
  nickname ??= 'Other'; // ignored — already has a value
  print(nickname); // Player1
}

/*
============================================================
PRACTICE QUESTIONS (Lesson 07 — Null Safety)

--- Nullable ? ---
1. Declare String? email (starts null). Print it. Assign a value, print.
   Set null again. Can you do String email = null; ? Try and comment.

2. List<String>? maybeList;  — print maybeList?.length (null-aware
   access). Then assign [] and ["a"] and print length safely.

3. Map<String, int>? scores; explore scores?["Math"] and what you get
   when scores is null vs when key is missing.

--- Bang ! ---
4. When should you use ! ? One good case, one bad case (crash risk).

5. String? title = "Hello"; String t = title!; print t.
   Then set title = null and show (commented) why title! would crash.

6. Prefer promotion: if (title != null) print title.length — no bang.
   Rewrite a bang example this safer way.

--- ?? and ??= ---
7. String? userName; print userName ?? "Guest"; assign name; print again.

8. int? age; int safeAge = age ?? 0; print. Change age and retest.

9. Difference ?? vs ??= with prints:
     String? nick; nick ??= "Player1"; nick ??= "Other";

10. settings map: print settings["theme"] ?? "light" when key missing.

--- Functions ---
11. String displayName(String? name) => name ?? "Anonymous";
    Test with null and with "Ali".

12. int strlen(String? s) → return 0 if null else s.length
    (use ?? or if). Do NOT crash on null.

13. Why does Dart force null safety? Name 1 bug it prevents in apps.
    Answer briefly.
============================================================
*/
