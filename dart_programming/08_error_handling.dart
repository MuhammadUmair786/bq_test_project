/// Lesson 08 — Error Handling (try / catch / finally)
/// Run: dart run dart_programming/08_error_handling.dart

void main() {
  print('=== Error Handling ===\n');

  // try   = put "risky" code here
  // catch = handle the error
  // finally = always runs (error or not)

  print('--- try / catch ---');
  try {
    int result = 10 ~/ 0; // divide by zero → throws
    print(result); // never runs
  } catch (e) {
    print('caught: $e');
  }

  print('\n--- catch specific type ---');
  try {
    int.parse('abc'); // not a number → FormatException
  } on FormatException catch (e) {
    print('FormatException: $e');
  } catch (e) {
    print('other error: $e');
  }

  print('\n--- finally (success) ---');
  try {
    print('work ok');
  } catch (e) {
    print('caught: $e');
  } finally {
    print('finally always runs');
  }

  print('\n--- finally (error) ---');
  try {
    throw Exception('Something went wrong');
  } catch (e) {
    print('caught: $e');
  } finally {
    print('finally always runs');
  }
}

/*
============================================================
PRACTICE QUESTIONS (Lesson 08 — Error Handling)

--- try / catch ---
1. int.parse("12.5") in try/catch → friendly message on FormatException.

2. int.parse("42") in try/catch → print success value (no error path).

3. List [1,2,3] access index 10 → catch and print "Invalid index".

4. double.parse("abc") → catch FormatException specifically with `on`.

--- functions ---
5. int safeDivide(int a, int b) → return -1 when b == 0 (catch or if),
   else return a ~/ b. Test (10,2) and (10,0).

6. int? tryParseAge(String text) → return int.tryParse(text)
   OR wrap int.parse in try/catch and return null on failure.
   Test "20" and "twenty".

--- finally ---
7. Prove finally runs on SUCCESS and on ERROR (two separate try blocks).

8. Simulate: status = "loading" → risky work → catch sets "failed" →
   finally prints status. Show both success and fail paths.

9. Why cleanup belongs in finally (not only after try)? 2–3 lines.

--- throw / custom ---
10. throw Exception("Out of stock"); catch and print e.

11. Write void withdraw(int balance, int amount) that throws if
    amount > balance. Call it from try/catch in main.

12. Catch (e, stackTrace) once and print only the first line of
    stackTrace (split by \n).

--- concept ---
13. Difference between catching ALL errors with catch (e) vs
    `on FormatException`? When is specific better?

14. Name 2 real app places you'd use try/catch (API, parse, file...).
============================================================
*/
