# Dart Programming — Student Lessons

Pure Dart examples. No Flutter UI. No online compiler needed.

## How to run (use the terminal)

This project is also a Flutter app. Clicking **Run** above `main()` often starts a **device / emulator** first — that is for Flutter, not these lessons.

For these files, run them as plain Dart in the terminal (from the **project root**):

```bash
dart run dart_programming/01_data_types.dart
```

Change the file name for any other lesson, for example:

```bash
dart run dart_programming/03_conditional_logic.dart
dart run dart_programming/10_oop.dart
```

Output appears in the terminal as `print(...)` lines. No phone or emulator needed.

### Optional: Code Runner extension

Install the **Code Runner** extension, open a lesson file, then right‑click → **Run Code**. That also runs with `dart` and skips the device.

## Lessons

| # | File | Topics |
|---|------|--------|
| 01 | `01_data_types.dart` | bool, String, int, double, List, Map |
| 02 | `02_operators.dart` | Logical + Relational operators |
| 03 | `03_conditional_logic.dart` | if / else / else if / ternary |
| 04 | `04_loops.dart` | for, while, do-while, ++/--, break, continue |
| 05 | `05_functions.dart` | return types, params, `=>`, named / required |
| 06 | `06_data_passing.dart` | pass-by-value vs pass-by-reference |
| 07 | `07_null_safety.dart` | `?`, `!`, `??` |
| 08 | `08_error_handling.dart` | try / catch / finally |
| 09 | `09_final_const.dart` | final vs const + compile-time vs runtime |
| 10 | `10_oop.dart` | class, object, constructor |


What is the output?

void main() {
  
}


What is the output?

int square(int n) => n * n;

void main() {
  int a = 3;
  print(square(++a));
  print(a);

  int sum = 0;
  for (int i = 1; i <= 3; i++) {
    sum += i;
  }
  print(sum);
}