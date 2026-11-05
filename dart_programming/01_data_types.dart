/// Lesson 01 — Data Types
/// Run: dart run dart_programming/01_data_types.dart

void main() {
  print('=== Data Types ===\n');

  // ---------- bool ----------
  // true or false only
  print('--- bool ---');
  bool isLoggedIn = true;
  bool hasError = false;
  print('isLoggedIn: $isLoggedIn');
  print('hasError: $hasError');
  print('isLoggedIn && !hasError: ${isLoggedIn && !hasError}');

  // ---------- String ----------
  // text — single or double quotes both work
  print('\n--- String ---');
  String firstName = 'Ali';
  String lastName = "Khan";
  String fullName = '$firstName $lastName'; // string interpolation
  print('firstName: $firstName');
  print('lastName: $lastName');
  print('fullName: $fullName');

  // Important String methods / properties
  print('\n--- String methods ---');
  String text = '  Hello Dart  ';
  print('length: ${text.length}');
  print('toUpperCase: ${text.toUpperCase()}');
  print('toLowerCase: ${text.toLowerCase()}');
  print('trim: "${text.trim()}"'); // removes spaces from both ends
  print('contains "Dart"? ${text.contains('Dart')}');
  print('startsWith "  He"? ${text.startsWith('  He')}');
  print('endsWith "t  "? ${text.endsWith('t  ')}');
  print('indexOf "Dart": ${text.indexOf('Dart')}');
  print('replaceAll: ${text.replaceAll('Dart', 'Flutter')}');
  print('substring(2, 7): "${text.substring(2, 7)}"');
  print('split: ${'a,b,c'.split(',')}');
  print('isEmpty: ${''.isEmpty}');
  print('isNotEmpty: ${'hi'.isNotEmpty}');

  // ---------- int ----------
  // whole numbers (no decimal)
  print('\n--- int ---');
  int age = 21;
  int score = 100;
  print('age: $age');
  print('score + 10: ${score + 10}');
  print('score ~/ 3: ${score ~/ 3}'); // integer division
  // Note: ~/ = integer division; / always gives a double
  print('isEven: ${score.isEven}');
  print('isOdd: ${age.isOdd}');
  print('abs of -5: ${(-5).abs()}');

  // ---------- double ----------
  // numbers with a decimal part
  print('\n--- double ---');
  double price = 19.99;
  double tax = 0.05;
  print('price: $price');
  print('price with tax: ${price * (1 + tax)}');
  print('round: ${price.round()}');
  print('floor: ${price.floor()}');
  print('ceil: ${price.ceil()}');
  print('toStringAsFixed(1): ${price.toStringAsFixed(1)}');

  // ---------- List ----------
  // ordered list — index starts at 0
  print('\n--- List ---');
  List<String> fruits = ['apple', 'banana', 'mango'];
  print('fruits: $fruits');
  print('fruits[0]: ${fruits[0]}');

  // Important List methods / properties
  print('\n--- List methods ---');
  fruits.add('orange'); // add at end
  print('after add: $fruits');
  fruits.insert(1, 'kiwi'); // insert at index
  print('after insert(1, kiwi): $fruits');
  fruits.addAll(['grape', 'peach']);
  print('after addAll: $fruits');
  print('length: ${fruits.length}');
  print('first: ${fruits.first}');
  print('last: ${fruits.last}');
  print('isEmpty: ${fruits.isEmpty}');
  print('contains banana? ${fruits.contains('banana')}');
  print('indexOf mango: ${fruits.indexOf('mango')}');
  fruits.remove('kiwi');
  print('after remove kiwi: $fruits');
  fruits.removeAt(0);
  print('after removeAt(0): $fruits');
  print('where starts with m: ${fruits.where((f) => f.startsWith('m')).toList()}');
  print('map toUpper: ${fruits.map((f) => f.toUpperCase()).toList()}');
  fruits.sort();
  print('after sort: $fruits');
  print('reversed: ${fruits.reversed.toList()}');
  fruits.clear();
  print('after clear: $fruits');

  // refill for a clean end demo
  fruits = ['apple', 'banana', 'mango'];
  print('reset fruits: $fruits');

  // ---------- Map ----------
  // key → value pairs
  print('\n--- Map ---');
  Map<String, dynamic> student = {
    'name': 'Sara',
    'age': 20,
    'isActive': true,
  };
  print('student: $student');
  print("student['name']: ${student['name']}");

  // Important Map methods / properties
  print('\n--- Map methods ---');
  student['city'] = 'Lahore'; // add / update a key
  print('after city: $student');
  print('keys: ${student.keys.toList()}');
  print('values: ${student.values.toList()}');
  print('entries: ${student.entries.toList()}');
  print('length: ${student.length}');
  print('containsKey name? ${student.containsKey('name')}');
  print('containsValue Sara? ${student.containsValue('Sara')}');
  print("putIfAbsent('email'): ${student.putIfAbsent('email', () => 'sara@mail.com')}");
  print('after putIfAbsent: $student');
  student.remove('isActive');
  print('after remove isActive: $student');
  student.update('age', (value) => value + 1);
  print('after update age: $student');
  student.forEach((key, value) {
    print('  $key → $value');
  });
  student.clear();
  print('after clear: $student');
}

/*
============================================================
PRACTICE QUESTIONS (Lesson 01 — Data Types)
Write answers below this comment (or temporarily in main).

--- String ---
1. city = "  Karachi  " → print trim, toUpperCase, toLowerCase,
   contains("chi"), startsWith("Ka") after trim, length after trim.

2. email = "Student@Mail.COM" → lowercase it, check endsWith(".com"),
   replaceAll("@", " at "), print substring before "@" (hint: indexOf).

3. sentence = "dart is fun" → split by space, print each word on a new
   line, then join them back with "-".

4. When is isEmpty true vs isNotEmpty? Show with "" and "hi".

--- int / double ---
5. n = -17 → print abs, isEven, isOdd, and n ~/ 5 vs n / 5.

6. price = 19.456 → print round, floor, ceil, toStringAsFixed(2).
   Which one would you use for money display? Why?

--- List ---
7. Start with [10, 20, 30]. Use add, insert(0, 5), addAll([40, 50]),
   then print first, last, length, contains(20), indexOf(30).

8. From [3, 8, 1, 8, 2]: remove(8) once, then removeAt(0), then sort,
   then print reversed.toList(). What is left?

9. nums = [1, 2, 3, 4, 5, 6] → print only evens with where(...).toList(),
   and print each number doubled with map((n) => n * 2).toList().

10. Difference: clear() vs removing items one by one? Demo clear()
    and show isEmpty afterwards.

--- Map ---
11. marks = {"Math": 80, "English": 70, "Science": 90}
    Print keys, values, average of values, containsKey("Math"),
    containsValue(100).

12. Add "Urdu" with putIfAbsent (value 75). Call putIfAbsent again for
    "Urdu" with 99 — does the value change? Why?

13. update("Math", (v) => v + 5), remove("English"), then forEach to
    print every key → value. Finally clear and print length.

14. student = {"name": "Ali", "age": 20}. Change age to 21 using []=,
    add "city", print student["missing"] — what do you get?

--- Mix ---
15. Parse "42" with int.parse and "3.14" with double.parse. Print both
    runtimeTypes.

16. Build a shopping cart: List of item names + Map of name → price.
    Print total bill by looping the list and looking up prices in the Map.
============================================================
*/
