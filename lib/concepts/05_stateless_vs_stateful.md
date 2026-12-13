# SLIDE 5 · Stateless vs Stateful

## One line

> **Stateless** = poster (can’t change itself).  
> **Stateful** = whiteboard (can erase & rewrite with `setState`).

---

## Chart

| | StatelessWidget | StatefulWidget |
|---|-----------------|----------------|
| Remembers? | No | Yes (`State`) |
| Changes UI how? | Parent rebuilds | `setState(() { … })` |
| Examples | Icon, static Text | Counter, form, switch |

```mermaid
flowchart LR
  Tap[User taps] --> SS[setState]
  SS --> B[build again]
  B --> UI[New UI]
```

---

## Shortcuts

```dart
setState(() {
  count++;   // change data + schedule rebuild
});
```

- `initState` → start once (timers, load)
- `dispose` → clean up (controllers, timers)

---

## Teacher tip

> If the screen must **remember** a toggle/counter → Stateful.  
> If it only **displays** what it was given → Stateless.
