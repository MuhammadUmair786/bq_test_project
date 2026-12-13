# SLIDE 1 · Widget & Widget Tree

## One line

> Everything on screen is a **Widget**.  
> Flutter stacks them into a **Widget Tree**.

---

## Picture

```text
        MaterialApp
             │
         Scaffold
        /        \
   AppBar        body
     │             │
   Text           Column
                 /  |  \
             Text  Button  Image
```

Parent → children. Children can have children. That’s the tree.

---

## Mermaid (project on screen)

```mermaid
flowchart TB
  A[MaterialApp] --> B[Scaffold]
  B --> C[AppBar]
  B --> D[body: Column]
  C --> E[Text title]
  D --> F[Text]
  D --> G[Button]
  D --> H[Image]
```

---

## Quick shortcuts

| Term | Meaning |
|------|---------|
| Widget | A UI Lego brick |
| Tree | Parent → child hierarchy |
| `build()` | “Draw me now” for this widget |
| Rebuild | Flutter draws that part again |

---

## Teacher tip

> Ask: “Who is the parent of the Button?”  
> If they can point on the tree, they understand Flutter structure.
