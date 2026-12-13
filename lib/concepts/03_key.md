# SLIDE 3 · Key — “The Unique ID Card”

![Key](images/key.png)

## One line

> A **Key** identifies a widget.  
> Flutter is fast at rebuilding — but can get confused when widgets **move** or look the same.

---

## Analogy — classroom

| | |
|--|--|
| Widgets | Students in the **same uniform** |
| Swap seats | Teacher may not notice who moved |
| **Key** | Each student’s **unique ID card** |

With IDs, the teacher knows *who* moved, even if they look identical.

---

## When do you need a Key?

| Situation | Key? |
|-----------|------|
| Static UI (`Text('Hello')`) | ❌ Not needed |
| List of items | ✅ Often |
| Items reorder / delete / add | ✅ Yes |
| StatefulWidget must keep its “memory” when moved | ✅ Yes |

---

## Picture

```text
WITHOUT keys (swap two tiles)     WITH keys
  [A] [B]  →  [B] [A]               [A🔑] [B🔑]
  Flutter: “same shapes?”           Flutter: “A moved left”
  State may stick to WRONG tile     State follows the right widget
```

---

## Teacher tip

> Key = **Who**. Context = **Where**.  
> Lists that change → reach for `Key` (often `ValueKey(id)`).
