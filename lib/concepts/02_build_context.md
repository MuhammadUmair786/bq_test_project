# SLIDE 2 · BuildContext — “The Address in the Family Tree”

![BuildContext](images/build_context.png)

## One line

> UI is a **Widget Tree**.  
> **BuildContext** is a handle to **where** a widget sits in that tree.

---

## Analogy — wedding hall

You’re at a huge wedding.  
To find the **Groom’s Father**, you must know **where you are standing**:

- Groom’s table? or Bride’s table?

**Context = your seat / address at the party.**

---

## What `context` answers

Every widget has its own `context`. It tells the widget:

1. Where am I in the tree?
2. Who is my parent?
3. How do I find info **above** me? (`Theme`, `MediaQuery`, `Provider`…)

```text
Theme / MediaQuery / Provider   ← look UP via context
            ▲
         Scaffold
            ▲
          Button (context)  ← “my address”
```

---

## Mermaid

```mermaid
flowchart TB
  T[Theme / Size / Provider] --> S[Scaffold]
  S --> B[Button]
  B -.->|context looks UP| T
```

---

## Teacher tip

> Context is the **Address**.  
> Without an address, a widget doesn’t know where to look for colors, screen size, or shared state.
