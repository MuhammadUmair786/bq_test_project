# SLIDE 9 · HTTP · GET vs POST

## One line

> **GET** = read from the server.  
> **POST** = send / create on the server.

---

## Chart

| | GET | POST |
|---|-----|------|
| Purpose | Fetch | Create / submit |
| Body | Usually none | JSON body |
| Typical status | `200 OK` | `201 Created` |
| Analogy | Borrow a book | Submit a new book |

```mermaid
flowchart LR
  App -->|GET /posts| Server
  Server -->|JSON| App
  App -->|POST + JSON| Server
```

---

## Request parts (10 sec)

```text
URL      → where
Headers  → labels (Content-Type, Auth)
Body     → the letter (mostly POST)
```

---

## Teacher tip

> Demo: press GET → see list. Press POST → see `201` in console.  
> Status code first, then decode JSON.
