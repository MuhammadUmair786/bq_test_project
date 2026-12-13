/// Lesson 11 — Async / Await / Future / .then
/// Run: dart run dart_programming/11_async_await.dart
///
/// Why this matters later in Flutter:
/// - Navigator.push(...).then(...) and await Navigator.push(...)
/// - FutureBuilder, API calls, Firebase, timers
/// Learn it here in plain Dart first (no UI).
void main() async {
  print('=== Async / Await / Future ===\n');

  // ---------- Sync vs Async ----------
  // Sync  = runs now, line by line, nothing else happens until it finishes
  // Async = starts work that finishes LATER (network, delay, file, navigation)
  print('--- Sync vs Async ---');
  print('${_time()} 1) start');
  print('${_time()} 2) sync work done');
  print('${_time()} 3) still sync\n');

  // ---------- Future.delayed ----------
  // Future = a value that will be ready in the future
  // Future.delayed = wait, then complete
  print('--- Future.delayed (without await) ---');
  print('${_time()} A) before delay');
  Future.delayed(const Duration(seconds: 1), () {
    print('${_time()} C) delay finished (callback ran later)');
  });
  print('${_time()} B) after starting delay (did NOT wait)\n');

  // Give the delay above time to finish before the next demos
  await Future.delayed(const Duration(seconds: 2));

  // ---------- async / await ----------
  // async on a function = it can use await
  // await = pause THIS function until the Future completes, then continue
  print('--- async / await ---');
  print('${_time()} before await');
  final message = await fakeApiCall();
  print('${_time()} after await → $message\n');

  // ---------- .then ----------
  // .then = another way to run code WHEN the Future completes
  // (same idea as await, different style)
  print('--- .then ---');
  print('${_time()} before .then');
  await fakeApiCall().then((value) {
    print('${_time()} inside .then → $value');
  });
  print('${_time()} after .then chain started + awaited\n');

  // ---------- await vs .then (same result) ----------
  print('--- same result, two styles ---');
  final withAwait = await loadUserName();
  print('await style: $withAwait');

  await loadUserName().then((name) {
    print('.then style: $name');
  });
  print('');

  // ---------- errors with Future ----------
  print('--- Future error + try/catch ---');
  try {
    await failingCall();
  } catch (e) {
    print('caught with await: $e');
  }

  await failingCall().catchError((e) {
    print('caught with .catchError: $e');
  });
  print('');

  // ---------- order practice ----------
  // Read the prints carefully: which line runs first?
  print('--- order check ---');
  print('${_time()} X');
  Future.delayed(const Duration(milliseconds: 500), () {
    print('${_time()} Z (delayed)');
  });
  print('${_time()} Y');
  await Future.delayed(const Duration(milliseconds: 700));
  print('\nDone. Re-read the timestamps above.');
}

// ----- helpers -----

String _time() {
  final now = DateTime.now();
  final h = now.hour.toString().padLeft(2, '0');
  final m = now.minute.toString().padLeft(2, '0');
  final s = now.second.toString().padLeft(2, '0');
  final ms = now.millisecond.toString().padLeft(3, '0');
  return '[$h:$m:$s.$ms]';
}

/// Pretend API / slow work — returns after 1 second
Future<String> fakeApiCall() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Data from server';
}

Future<String> loadUserName() async {
  await Future.delayed(const Duration(milliseconds: 400));
  return 'Ali';
}

Future<void> failingCall() async {
  await Future.delayed(const Duration(milliseconds: 200));
  throw Exception('Network failed');
}

/*
============================================================
PRACTICE QUESTIONS (Lesson 11 — Async / Await / Future)

--- Concepts ---
1. In your words: what is a Future? (1–2 lines)

2. What does async mean on a function? What does await do?

3. Why does print B run BEFORE print C in the Future.delayed demo
   (the one WITHOUT await)?

--- Future.delayed ---
4. Print "start", then wait 2 seconds with Future.delayed + await,
   then print "end". Use timestamps like _time().

5. Start TWO delays without awaiting the first one:
     Future.delayed(1s) → print "one"
     Future.delayed(2s) → print "two"
   Then await 2.5 seconds. Predict the order, then run and check.

--- async / await ---
6. Write Future<int> squareLater(int n) that waits 500ms then returns n*n.
   Call it with await and print the result.

7. Write an async function fetchGreeting(String name) that waits 1s and
   returns "Hello, <name>". Call it from main with await.

--- .then ---
8. Call squareLater(5) using .then (no await inside the callback) and
   print the result. Then also try the await style.

9. Chain: fakeApiCall().then((msg) => print(msg.toUpperCase()));

--- Errors ---
10. Make a Future that throws after 300ms. Catch it with try/catch + await.

11. Catch the same error with .catchError instead.

--- Predict the output ---
12. What prints, and in what order?
      print('A');
      Future.delayed(Duration(seconds: 0), () => print('B'));
      print('C');

13. What is wrong here? Fix it.
      void main() {
        final text = fakeApiCall(); // missing await / typing issue
        print(text);
      }
============================================================
*/
