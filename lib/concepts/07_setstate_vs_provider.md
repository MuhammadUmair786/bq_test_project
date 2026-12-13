# SLIDE 7 · setState vs Provider

## One line

> **setState** = room light switch (local).  
> **Provider** = power station for the whole building.

---

## Chart

| | setState | Provider |
|---|----------|----------|
| Data lives in | Screen’s `State` | `ChangeNotifier` |
| Share across screens | Pass / pop manually | `watch` / `read` |
| Best for | Small demos | Multi-screen apps |

```mermaid
flowchart TB
  subgraph setState["setState world"]
    D1[Dashboard State] --> A1[Add screen]
    A1 -->|pop result| D1
  end
  subgraph provider["Provider world"]
    P[TasbeehProvider] --> D2[Dashboard]
    P --> A2[Add]
    P --> C2[Counter]
  end
```

---

## watch vs read (Provider)

| | `context.watch` | `context.read` |
|---|-----------------|----------------|
| Rebuild UI? | Yes | No |
| Use in | `build` | `onPressed` |
| Analogy | Live scoreboard | Remote control |

```text
change data → notifyListeners() → watching widgets rebuild
```

---

## Teacher tip

> Do Tasbeeh with setState first, then Provider.  
> Ask: “Where does the list live now?” — that’s the whole lesson.
