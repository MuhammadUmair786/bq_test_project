/// Lesson 02 — Operators (Logical + Relational)
/// Run: dart run dart_programming/02_operators.dart

void main() {
  print('=== Operators ===\n');

  // ============================================================
  // Logical Operators — combine or flip true/false
  // ============================================================

  bool a = true;
  bool b = false;
  print('a: $a,  b: $b\n');

  // && (AND) — true only if BOTH sides are true
  print('--- &&  (AND) ---');
  print('true  && true  = ${true && true}');
  print('true  && false = ${true && false}');
  print('false && true  = ${false && true}');
  print('false && false = ${false && false}');

  // || (OR) — true if AT LEAST ONE side is true
  print('\n--- ||  (OR) ---');
  print('true  || true  = ${true || true}');
  print('true  || false = ${true || false}');
  print('false || true  = ${false || true}');
  print('false || false = ${false || false}');

  // ! (NOT) — flips true ↔ false
  print('\n--- !   (NOT) ---');
  print('!true  = ${!true}');
  print('!false = ${!false}');

  // Real example
  print('\n--- Logical example ---');
  bool hasTicket = true;
  bool isBanned = false;
  print('can enter? ${hasTicket && !isBanned}');

  // ============================================================
  // Relational Operators — compare two values → true/false
  // ============================================================

  int x = 10;
  int y = 20;
  print('\nx: $x,  y: $y\n');

  print('--- ==  (equal to) ---');
  print('x == 10: ${x == 10}');
  print('x == y:  ${x == y}');

  print('\n--- !=  (not equal to) ---');
  print('x != y:  ${x != y}');
  print('x != 10: ${x != 10}');

  print('\n--- >   (greater than) ---');
  print('y > x: ${y > x}');
  print('x > y: ${x > y}');

  print('\n--- <   (less than) ---');
  print('x < y: ${x < y}');
  print('y < x: ${y < x}');

  print('\n--- >=  (greater than or equal) ---');
  print('x >= 10: ${x >= 10}');
  print('x >= y:  ${x >= y}');

  print('\n--- <=  (less than or equal) ---');
  print('x <= 10: ${x <= 10}');
  print('y <= x:  ${y <= x}');

  // Combine relational + logical
  print('\n--- Combine ---');
  int age = 18;
  bool hasId = true;
  print('may vote? ${age >= 18 && hasId}');
}

/*
============================================================
PRACTICE QUESTIONS (Lesson 02 — Operators)

--- Relational ---
1. a = 7, b = 7, c = 10 → print results of ==, !=, >, <, >=, <= for
   pairs (a,b) and (a,c).

2. Compare two Strings: "Ali" == "ali" and "Ali" == "Ali".
   Are String comparisons case-sensitive in Dart?

3. marks = 50 → check marks >= 50 and marks > 50. Which one means Pass
   if Pass needs at least 50?

--- Logical ---
4. When is && true? When is || true? Explain in one sentence each,
   then print all 4 combinations for each operator (truth table).

5. age = 16, hasPermission = true → canWatch if age >= 18 OR hasPermission.
   Print the result. Change age to 20 / permission to false and retest.

6. isOnline = true, isPremium = false → print "show ads" only when
   online AND NOT premium. Use && and !.

7. hasTicket = true, isBanned = false, isSoldOut = false →
   canEnter = hasTicket && !isBanned && !isSoldOut. Print it.
   Flip each flag one by one and observe.

--- Combine ---
8. Fix: canDrive = age > 18 && hasLicense  so that age 18 is allowed.

9. temperature = 36 → print "fever" if temperature >= 37.5, else "normal"
   (use relational ops; you may use if — focus is the comparison).

10. Write one expression: user can checkout if cartCount > 0 AND
    (isLoggedIn OR isGuestCheckout). Invent bool values and print.

11. Predict without running: true && false || true
    Then print it. Add parentheses two different ways and compare.

12. Why is !important for flags like isBanned / isEmpty?
    Give a real app-style example in 2 lines.
============================================================
*/
