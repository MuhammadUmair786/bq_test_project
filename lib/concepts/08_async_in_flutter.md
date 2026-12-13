# SLIDE 8 · Async in Flutter (Future)

## One line

> A **Future** = “value coming later.”  
> UI must **wait** without freezing the app.

---

## Timeline

```text
NOW                         LATER
tap button ──► spinner ──► data / error
              (Future running)
```

```mermaid
flowchart LR
  S[Start Future] --> W[waiting]
  W --> D[hasData → show UI]
  W --> E[hasError → message]
```

---

## Classroom shortcuts

| Tool | Use |
|------|-----|
| `async` / `await` | Wait in a function (preferred) |
| `.then` | Callback style |
| `FutureBuilder` | Wire a Future to UI states |
| `await Navigator.push` | Wait until next screen pops |

---

## Teacher tip

> Teach Dart lesson 11 **before** FutureBuilder, API, Firebase, or `await push`.  
> Same Future idea — now it paints a spinner.
