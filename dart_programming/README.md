# Dart Programming — Class Slides

Pure Dart. No Flutter UI. Run from project root:

```bash
dart run dart_programming/01_data_types.dart
```

---

# Lessons at a glance

| # | Topic | # | Topic |
|---|--------|---|--------|
| 01 | Data types | 07 | Null safety |
| 02 | Operators | 08 | Error handling |
| 03 | Conditionals | 09 | final vs const |
| 04 | Loops | 10 | OOP |
| 05 | Functions | 11 | async / await |
| 06 | **Pass by value vs reference** | | |

Finish **11** before Flutter futures, APIs, Firebase.

---

# SLIDE · Pass by Value vs Pass by Reference

## One-line rule

| | Pass by **value** | Pass by **reference** |
|---|-------------------|------------------------|
| What you send | A **photocopy** | The **same object** |
| Change inside function | Original stays safe | Original can change |
| Types | `int` `double` `bool` `String` | `List` `Map` objects |

```text
VALUE                          REFERENCE
score ──photocopy──► fn       fruits ──same list──► fn
         ✂ copy                        🔗 shared
fn changes copy only           fn.add(...) changes caller too
```

---

## Pass by value = photocopy

```dart
int score = 10;
bumpInt(score);   // function gets a copy
// score is still 10
```

**Analogy:** You photocopy your homework. Friend scribbles on the copy — yours is clean.

---

## Pass by reference = same locker

```dart
List<String> fruits = ['apple'];
addFruit(fruits); // same list in memory
// fruits is now ['apple', 'mango']
```

**Analogy:** You give a friend the key to your locker. What they put in, you see too.

---

## Memory picture

```mermaid
flowchart LR
  subgraph value["Pass by value"]
    A["score = 10"] -->|copy| B["fn: value = 11"]
  end
  subgraph ref["Pass by reference"]
    C["fruits ──► List"] --> D["fn uses SAME List"]
  end
```

---

## Quick check (ask the class)

| Call | Does caller change? |
|------|---------------------|
| `bumpInt(score)` on an `int` | No |
| `list.add('x')` inside fn | Yes |
| `person.age++` inside fn | Yes |
| `name = 'New'` on a `String` param | No (new string, not same) |

---

## Teacher tip

> Dart people often say “everything is a reference” under the hood —  
> for students, teach the **practical rule**:  
> **numbers / bool / String → behave like value**  
> **List / Map / your classes → mutating fields/items affects the caller**.

Same idea later in Flutter: sharing one `Tasbeeh` object across screens = reference.

---

# Other quick slides

## final vs const

| | `final` | `const` |
|---|---------|---------|
| When | Once, at **runtime** | Known at **compile time** |
| Example | `final now = DateTime.now();` | `const pi = 3.14;` |

## Null operators

| Op | Meaning |
|----|---------|
| `T?` | May be null |
| `!` | “Trust me, not null” |
| `??` | Use fallback if null |

## await vs .then

```text
Future ──waiting──► value / error

await  → pause here, then continue (preferred in class)
.then  → callback chain
```

## Class tip

Predict the `print` **before** running. Then run. Argue. Re-run.
