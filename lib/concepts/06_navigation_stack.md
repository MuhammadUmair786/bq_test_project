# SLIDE 6 · Navigation Stack

## One line

> Screens stack like plates.  
> **push** = add plate on top · **pop** = remove top plate.

---

## Picture

```text
        ┌─────────────┐
        │  Screen B   │  ← visible (top)
        ├─────────────┤
        │  Screen A   │
        ├─────────────┤
        │    Home     │
        └─────────────┘
```

```mermaid
flowchart TB
  A[Screen A] -->|push| B[Screen B]
  B -->|pop| A
```

---

## Data?

| Pattern | Idea |
|---------|------|
| push only | Just open next screen |
| Constructor args | Pass data **forward** |
| `pop(value)` + `await push` | Return data **back** |

---

## Shortcuts

```dart
Navigator.push(context, MaterialPageRoute(builder: (_) => Next()));
Navigator.pop(context);           // go back
Navigator.pop(context, result);   // go back + return value
```

---

## Teacher tip

> Draw the stack on the whiteboard every time someone gets lost.  
> “What’s on top?” = what the user sees.
