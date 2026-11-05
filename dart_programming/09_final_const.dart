/// Lesson 09 — final vs const (+ Compile Time vs Runtime)
/// Run: dart run dart_programming/09_final_const.dart

void main() {
  print('=== final vs const ===\n');

  // Compile Time = code is being translated (BEFORE the app runs)
  // Runtime      = app is actually running on a device / emulator

  // ---------- const ----------
  // Compile-time constant — value known BEFORE the program runs
  // "Fixed forever at the factory"
  // Used for values that never change (like pi = 3.14)
  print('--- const (compile-time) ---');
  const double pi = 3.14;
  const int maxStudents = 40;
  const String appName = 'BQ Student App';
  print('pi: $pi');
  print('maxStudents: $maxStudents');
  print('appName: $appName');

  // This would NOT compile (needs runtime data):
  // const now = DateTime.now();

  // ---------- final ----------
  // Runtime constant — set only ONCE, but decided while app runs
  // "Fixed once the choice is made"
  // Used for current time, data from DB, user input, etc.
  print('\n--- final (runtime) ---');
  final DateTime startedAt = DateTime.now();
  print('startedAt: $startedAt');

  final String greeting = 'Hello at ${startedAt.hour}:${startedAt.minute}';
  print(greeting);

  // final variable cannot be reassigned,
  // but its contents CAN be changed if it is a List/Map
  print('\n--- final list can still grow ---');
  final List<int> scores = [10, 20];
  scores.add(30); // OK — mutating contents
  print('scores: $scores');
  // scores = [1, 2]; // ← NOT allowed — cannot reassign final

  // ---------- Side-by-side ----------
  print('\n--- Side-by-side ---');
  const int factoryNumber = 7; // known at compile time
  final int chosenNumber = DateTime.now().second % 10; // chosen at runtime
  print('const: $factoryNumber');
  print('final: $chosenNumber');
}

/*
============================================================
PRACTICE QUESTIONS (Lesson 09 — final vs const)

--- Classify ---
1. const or final (or either)?
     - 3.14159
     - DateTime.now()
     - "BQ App"
     - value from TextField / user input
     - API response id
     - maxRetries = 3 hard-coded

2. One sentence each: compile time vs runtime.

--- const ---
3. Declare const pi, const appName, const List days = ["Mon","Tue"].
   Try days.add("Wed") — what happens? Comment the line.

4. Uncomment const now = DateTime.now(); read the error; re-comment.
   What does it teach about compile-time constants?

5. Two const lists with same values:
     const a = [1,2,3]; const b = [1,2,3];
   Print identical(a, b). Try the same with non-const lists.

--- final ---
6. final List<String> names = ["Ali"]; add "Sara".
   Try names = ["Omar"] — comment the error. Explain reassign vs mutate.

7. final Map scores = {"Math": 80}; update a value; try reassigning
   the whole map. What is allowed?

8. final started = DateTime.now(); print it twice with a tiny loop delay
   mindset — why couldn't this be const?

--- Choose wisely ---
9. In Flutter/Dart, when prefer const over final? Give 2 examples
   (e.g. padding value, widget, config string).

10. Can a final variable hold a const value? Can a const variable be
    assigned later at runtime? Answer yes/no with a tiny demo.

11. Fix the mistake (explain, don't just delete):
      const int count = someList.length;  // someList built at runtime

12. Write a short rule of thumb for students:
      "Use const when ____. Use final when ____. Use var when ____."
============================================================
*/
