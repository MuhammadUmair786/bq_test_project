# SLIDE 4 · Comparison — Context vs Key

![Context vs Key](images/context_vs_key.png)

## At a glance

| Concept | Simple definition | Real-world analogy |
|---------|-------------------|--------------------|
| **BuildContext** | The **Where** of a widget | Your **home address** on a city map |
| **Key** | The **Who** of a widget | Your **CNIC / National ID** |

---

## One chart

```mermaid
flowchart LR
  subgraph where["WHERE"]
    C[BuildContext]
  end
  subgraph who["WHO"]
    K[Key]
  end
  C -->|find Theme, size, Provider| T[Ancestors]
  K -->|preserve identity in lists| L[Correct State]
```

---

## 10-second quiz

| Question | Answer |
|----------|--------|
| Need Theme color? | Context |
| List items swap and state sticks wrong? | Key |
| `Navigator.of(context)` | Context |
| `ListTile(key: ValueKey(id))` | Key |

---

## Teacher tip

> Write on board: **Context = Where · Key = Who**  
> Students remember the pair forever.
