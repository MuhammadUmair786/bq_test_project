/// Lesson 05 — Functions (return, params, =>, named parameters)
/// Run: dart run dart_programming/05_functions.dart

void main() {
  print('=== Functions ===\n');

  // ---------- Return type ----------
  // type before the name = what the function gives back
  print('--- Return type ---');
  print('add(3, 4) = ${add(3, 4)}');
  print(greet('Ali'));
  sayHello(); // void = returns nothing

  // ---------- Parameters ----------
  // values you pass IN when calling
  print('\n--- Parameters ---');
  print('area(5, 3) = ${area(5, 3)}');
  print(fullName('Sara', 'Ahmed'));

  // ---------- One-line (arrow) function ----------
  // use => when body is a single expression
  // example: int add(int a, int b) => a + b;
  print('\n--- One-line (=>) ---');
  print('multiply(6, 7) = ${multiply(6, 7)}');
  print('isEven(8) = ${isEven(8)}');
  print('isEven(7) = ${isEven(7)}');

  // ---------- Named parameters { } ----------
  // callers use name: value — order does not matter
  print('\n--- Named parameters ---');
  print(describe(name: 'Bike', speed: 40));
  print(describe(speed: 40, name: 'Bike')); // same result, different order

  // named params are OPTIONAL by default
  print('\n--- Optional named ---');
  print(greetUser());
  print(greetUser(name: 'Omar'));

  // required = must be provided
  print('\n--- required named ---');
  print(createAccount(email: 'a@b.com', password: 'secret'));
  // createAccount(email: 'a@b.com'); // ← error: password is required
}

// ----- helpers (main stays on top) -----

int add(int a, int b) {
  return a + b;
}

String greet(String name) {
  return 'Hello, $name';
}

void sayHello() {
  print('Hello from a void function');
}

double area(double width, double height) {
  return width * height;
}

String fullName(String first, String last) {
  return '$first $last';
}

int multiply(int a, int b) => a * b;

bool isEven(int n) => n % 2 == 0;

String describe({String name = 'Unknown', int speed = 0}) {
  return '$name goes $speed km/h';
}

String greetUser({String name = 'Guest'}) {
  return 'Welcome, $name';
}

String createAccount({
  required String email,
  required String password,
}) {
  return 'Account created for $email';
}

/*
============================================================
PRACTICE QUESTIONS (Lesson 05 — Functions)

--- Return type & parameters ---
1. int subtract(int a, int b) → return a - b. Call from main with prints.

2. double celsiusToFahrenheit(double c) → formula F = C * 9/5 + 32.
   Test with 0, 37, 100.

3. bool isAdult(int age) → true if age >= 18. Print for 16 and 21.

4. void printTable(int n) → print n*1 .. n*10. Call printTable(7).

5. Difference void vs String return type? One example each.

--- Arrow functions => ---
6. maxOf(int a, int b) => ... (larger value). Also minOf with =>.

7. Rewrite isEven as a normal { return ...; } function AND as =>.
   Call both.

8. String shout(String text) => text.toUpperCase(); Test it.

--- Named / required / optional ---
9. String intro({required String name, int age = 18})
   Call with only name, then with name + age (order swapped).

10. Try createAccount(email only). Read the error, comment it out.
    What does required protect you from?

11. Write String orderPizza({required String size, String topping = "cheese"})
    Call three ways: size only; size+topping; topping first then size.

12. Mix: void register(String email, {required String password, String role = "user"})
    Call it correctly. Can you omit email? Why / why not?

--- Design practice ---
13. Write int sumList(List<int> nums) that returns the total.

14. Write String gradeFromScore(int score) using else-if inside,
    returning "A"/"B"/"C"/"D"/"F".

15. Why put helper functions below main in these lesson files?
    (Think: Run button / reading order.) Answer briefly.
============================================================
*/
