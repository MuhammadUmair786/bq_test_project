/// Lesson 04 — Loops (+ ++/-- + break/continue)
/// Run: dart run dart_programming/04_loops.dart

void main() {
  print('=== Loops ===\n');

  // ---------- for ----------
  print('--- for ---');
  for (int i = 1; i <= 5; i++) {
    print('i = $i');
  }

  // ---------- for-in ----------
  print('\n--- for-in ---');
  List<String> colors = ['red', 'green', 'blue'];
  for (String color in colors) {
    print(color);
  }

  // ---------- while ----------
  // checks condition BEFORE each loop (may run 0 times)
  print('\n--- while ---');
  int count = 1;
  while (count <= 3) {
    print('count = $count');
    count++;
  }

  // ---------- do-while ----------
  // runs body ONCE, then checks condition (always at least once)
  print('\n--- do-while ---');
  int n = 5;
  do {
    print('n = $n');
    n++;
  } while (n < 5); // condition false, but body already ran once

  // ============================================================
  // Increment / Decrement
  // ============================================================

  // Prefix (++i): change FIRST, then use the new value
  print('\n--- Prefix (++i, --i) ---');
  int p = 5;
  print('p starts: $p');
  print('++p returns: ${++p}'); // becomes 6, returns 6
  print('p now: $p');
  print('--p returns: ${--p}'); // becomes 5, returns 5
  print('p now: $p');

  // Postfix (i++): use CURRENT value, THEN change
  print('\n--- Postfix (i++, i--) ---');
  int q = 5;
  print('q starts: $q');
  print('q++ returns: ${q++}'); // returns 5, then becomes 6
  print('q now: $q');
  print('q-- returns: ${q--}'); // returns 6, then becomes 5
  print('q now: $q');

  // ============================================================
  // break & continue
  // ============================================================

  // break = exit the loop immediately
  print('\n--- break ---');
  for (int i = 1; i <= 10; i++) {
    if (i == 4) {
      print('Hit 4 → break');
      break;
    }
    print('i = $i');
  }

  // continue = skip this iteration only
  print('\n--- continue ---');
  for (int i = 1; i <= 5; i++) {
    if (i == 3) {
      print('Hit 3 → skip');
      continue;
    }
    print('i = $i');
  }
}

/*
============================================================
PRACTICE QUESTIONS (Lesson 04 — Loops)

--- for / for-in ---
1. Print 1..10 with for. Then print 10..1 with for (countdown).

2. Print the multiplication table of 5 (5x1 .. 5x10) using for.

3. colors = ["red", "green", "blue"] → print each with for-in.
   Then print with index using a classic for (i = 0; i < length; i++).

4. Sum all numbers in [4, 7, 2, 9] with a for loop. Print the sum.

5. word = "DART" → print each character (split('') or similar).

--- while / do-while ---
6. Print 1..10 with while. Then again with do-while.

7. do-while that prints "Try again" once even when condition starts false.
   Rewrite with while and show it prints nothing. Explain the difference.

8. Simulate password attempts: correctPassword = "1234", attempt starts
   wrong; use a while/do-while style loop counter max 3 tries (hardcode
   attempts list like ["0000","1111","1234"]).

--- ++ / -- ---
9. Predict then verify:
     int x = 3; print(x++); print(x); print(++x); print(x);

10. int y = 10; print(y--); print(--y); Explain each line's output.

11. In a for header, what is the difference between i++ and ++i for the
    loop count 0..4? Try both and comment.

--- break / continue ---
12. nums = [2, 5, 8, 11, 14] → print only odds (continue for evens).

13. Loop 1..20, break at the first multiple of 7. Print that number.

14. Loop 1..10: skip multiples of 3 (continue), but break if you hit 8.
    What gets printed?

15. Search list [3, 6, 9, 12, 15] for the first value > 10 using
    for-in + break. Print "found: ..." or "not found".

--- Mix ---
16. Nested loops: print a 3x3 grid of "*" (3 rows, each with 3 stars).

17. Factorial of 5 using a for or while loop (5! = 120). Print result.
============================================================
*/
