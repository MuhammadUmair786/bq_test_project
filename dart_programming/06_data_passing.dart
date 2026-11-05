/// Lesson 06 — Data Passing (value vs reference)
/// Run: dart run dart_programming/06_data_passing.dart

void main() {
  print('=== Data Passing ===\n');
  // Pass by value (photocopy): int, bool, double, String
  // Pass by reference (sharing): List, Map, Object

  // ---------- Pass by Value ----------
  print('--- Pass by Value: int ---');
  int score = 10;
  print('before: $score');
  bumpInt(score); // sends a photocopy
  print('after:  $score'); // still 10!

  print('\n--- Pass by Value: bool ---');
  bool flag = true;
  print('before: $flag');
  flipBool(flag);
  print('after:  $flag'); // still true

  print('\n--- Pass by Value: double ---');
  double price = 9.99;
  print('before: $price');
  raiseDouble(price);
  print('after:  $price'); // still 9.99

  print('\n--- Pass by Value: String ---');
  String name = 'Ali';
  print('before: $name');
  changeString(name);
  print('after:  $name'); // still Ali

  // ---------- Pass by Reference ----------
  print('\n--- Pass by Reference: List ---');
  List<String> fruits = ['apple', 'banana'];
  print('before: $fruits');
  addFruit(fruits); // same list is shared
  print('after:  $fruits'); // changed!

  print('\n--- Pass by Reference: Map ---');
  Map<String, int> ages = {'Ali': 20};
  print('before: $ages');
  addAge(ages);
  print('after:  $ages'); // changed!

  print('\n--- Pass by Reference: Object ---');
  Person person = Person('Sara', 21);
  print('before: $person');
  birthday(person);
  print('after:  $person'); // age changed!
}

void bumpInt(int value) {
  value = value + 1;
  print('inside: $value');
}

void flipBool(bool value) {
  value = !value;
  print('inside: $value');
}

void raiseDouble(double value) {
  value = value + 1.0;
  print('inside: $value');
}

void changeString(String value) {
  value = 'Changed';
  print('inside: $value');
}

void addFruit(List<String> list) {
  list.add('mango');
}

void addAge(Map<String, int> map) {
  map['Omar'] = 22;
}

void birthday(Person p) {
  p.age = p.age + 1;
}

class Person {
  String name;
  int age;

  Person(this.name, this.age);

  @override
  String toString() => 'Person($name, $age)';
}

/*
============================================================
PRACTICE QUESTIONS (Lesson 06 — Data Passing)

--- Pass by value (photocopy) ---
1. int n = 5; write doubleIt(n) that does value = value * 2 inside.
   Print before, inside, after. Does n change?

2. Same idea for bool, double, and String (flip / add 1.0 / reassign
   text). Confirm originals stay the same.

3. Why are String changes inside a function not visible outside?
   (Immutability + photocopy.) Answer in 2–3 lines.

--- Pass by reference (sharing) ---
4. void fillZeros(List<int> list) → set every item to 0. Show caller list
   changes. Also try list.add(99) and show it.

5. void bumpAges(Map<String, int> ages) → add 1 to every value (use
   keys or update). Print map before/after from main.

6. void rename(Person p, String newName) → change p.name. Print person
   before/after from main.

7. Two variables pointing to same List:
     var a = [1, 2]; var b = a; b.add(3);
   Print a and b. What happened?

--- Reassign vs mutate ---
8. Inside a function: list = []  — does the caller's list become empty?
   Try it. Then try list.clear(). Compare.

9. Inside a function: map = {} vs map.clear() — same experiment.

10. For Person: p = Person("Other", 0) inside a function vs p.age++.
    Which one affects the caller? Demo both.

--- Concept checks ---
11. Classify each: int, bool, double, String, List, Map, your Person
    object → value or reference when passed to a function?

12. In Flutter/apps, why does mutating a List in a function matter for
    UI state? Short answer (2–4 lines).
============================================================
*/
