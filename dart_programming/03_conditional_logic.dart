/// Lesson 03 — Conditional Logic (if / else / else if / ternary)
/// Run: dart run dart_programming/03_conditional_logic.dart

void main() {
  print('=== Conditional Logic ===\n');

  // ---------- if / else ----------
  print('--- if / else ---');
  int temperature = 35;

  if (temperature > 30) {
    print('It is hot');
  } else {
    print('It is not hot');
  }

  // ---------- Boolean logic in conditions ----------
  print('\n--- Boolean logic ---');
  bool isWeekend = true;
  bool isRaining = false;

  if (isWeekend && !isRaining) {
    print('Go outside');
  } else {
    print('Stay indoors');
  }

  // ---------- else if ----------
  // first matching branch wins
  print('\n--- else if ---');
  int score = 78;

  if (score >= 90) {
    print('Grade: A');
  } else if (score >= 80) {
    print('Grade: B');
  } else if (score >= 70) {
    print('Grade: C');
  } else if (score >= 60) {
    print('Grade: D');
  } else {
    print('Grade: F');
  }

  // ---------- Nested if ----------
  print('\n--- Nested if ---');
  bool isLoggedIn = true;
  bool isAdmin = false;

  if (isLoggedIn) {
    if (isAdmin) {
      print('Admin panel');
    } else {
      print('User home');
    }
  } else {
    print('Please log in');
  }

  // ---------- Ternary ----------
  // short one-line if/else that returns a value
  // condition ? if-true : if-false
  print('\n--- Ternary ---');
  int age = 16;
  String status = age >= 18 ? 'Adult' : 'Minor';
  print('age: $age → $status');

  int marks = 55;
  String result = marks >= 50 ? 'Pass' : 'Fail';
  print('marks: $marks → $result');
}

/*
============================================================
PRACTICE QUESTIONS (Lesson 03 — Conditional Logic)

--- if / else ---
1. number of your choice → print "Positive", "Negative", or "Zero".

2. hour = 14 (0–23). Print "Morning" / "Afternoon" / "Evening" /
   "Night" with else-if. Test with 8, 14, 19, 23.

3. username and password (hardcode strings). Print "Login success"
   only if both match expected values; else "Login failed".

--- else if / order ---
4. Traffic light: "red", "yellow", "green", else "invalid".

5. Grade ladder A/B/C/D/F for score. Then deliberately put score >= 60
   BEFORE score >= 90 and show why a score of 95 becomes wrong.
   Fix the order again.

6. BMI categories with else-if (use a double bmi you choose):
   underweight / normal / overweight / obese (any simple thresholds).

--- Nested if ---
7. if logged in → if isPremium print "Premium Home" else "Free Home";
   else "Login first".

8. Shop: if age >= 18 → if hasMoney print "Buy" else "Not enough";
   else print "Too young".

--- Ternary ---
9. Convert to ternary and print:
     if (marks >= 50) result = "Pass"; else result = "Fail";

10. max = a > b ? a : b for a=12, b=20. Also write min with ternary.

11. Nested ternary (keep it readable): score → "Excellent" (>=90),
    "Good" (>=70), else "Keep practicing". Prefer else-if if it gets messy —
    write both versions.

--- Mix ---
12. Discount: if isMember && total >= 1000 → 10% off, else if isMember → 5%,
    else 0%. Print final payable amount.

13. When would you choose ternary over if/else? When not?
    Answer in 3–4 lines with one example each.
============================================================
*/
