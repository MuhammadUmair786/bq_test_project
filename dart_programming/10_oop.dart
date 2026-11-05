/// Lesson 10 — Object-Oriented Programming (OOP)
/// Run: dart run dart_programming/10_oop.dart

void main() {
  print('=== OOP ===\n');

  // OOP = objects that contain data + code to work with that data
  // Everything in Dart is an object (including numbers and functions!)

  print('--- Everything is an object ---');
  print('10.runtimeType  = ${10.runtimeType}');
  print('"hi".runtimeType = ${'hi'.runtimeType}');
  print('true.runtimeType = ${true.runtimeType}');

  // Class  = blueprint / template (e.g. a Car blueprint)
  // Object = actual instance from that class (e.g. your Toyota)
  // Constructor = special function that initializes a new object

  print('\n--- Class, Object, Constructor ---');
  Car toyota = Car('Toyota', 2020); // calls constructor
  Car honda = Car('Honda', 2022);

  print(toyota);
  print(honda);
  print('toyota.brand: ${toyota.brand}');
  print('toyota.year:  ${toyota.year}');

  print('\n--- Methods (behavior) ---');
  toyota.honk();
  honda.drive(30);
  toyota.drive(15);
  print(toyota);
  print(honda);

  print('\n--- Objects are independent ---');
  print('toyota km: ${toyota.kmDriven}');
  print('honda km:  ${honda.kmDriven}');
}

/// Class = blueprint for Car objects
class Car {
  String brand;
  int year;
  int kmDriven;

  /// Constructor — runs when you write Car(...)
  Car(this.brand, this.year, {this.kmDriven = 0});

  void honk() {
    print('$brand says: Beep beep!');
  }

  void drive(int km) {
    kmDriven += km;
    print('$brand drove $km km (total: $kmDriven)');
  }

  @override
  String toString() => 'Car($brand, $year, km: $kmDriven)';
}

/*
============================================================
PRACTICE QUESTIONS (Lesson 10 — OOP)

--- Basics ---
1. In your words: Class vs Object vs Constructor (1–2 lines each).

2. Why does 10.runtimeType print "int"? What does "everything is an
   object" mean for beginners?

3. Create class Student { name, rollNo }. Make 2 objects and print them
   (add toString).

--- Methods & state ---
4. Add introduce() → prints "I am <name>, roll <rollNo>". Call it.

5. Add marks (int). Add method isPass() => marks >= 50. Test two students.

6. Why are toyota.kmDriven and honda.kmDriven different after drive()?
   What does that teach about separate objects?

--- Constructors ---
7. Add optional named age with default 18 on Student.
   Create one student with age, one without.

8. Add a named constructor Student.guest(String name) that sets
   rollNo = 0 and age = 0 (or similar). Print a guest student.

9. What runs first when you write Student("Ali", 101)?
   (Constructor initializing fields.)

--- Design practice ---
10. class BankAccount { owner, balance }
    Methods: deposit(amount), withdraw(amount) (don't go below 0),
    printSummary(). Demo in main with 2 accounts.

11. class Rectangle { width, height }
    Methods: area(), perimeter(). Create two rectangles and compare areas.

12. class Product { name, price }
    Method: discountedPrice(double percent). Print original vs discounted.

--- Concepts ---
13. Can two objects have the same field values but still be different
    objects? Show with identical() or by mutating one only.

14. Where would you use a class in a Flutter app? Name 2 examples
    (e.g. User model, Cart item). Brief answer.
============================================================
*/
