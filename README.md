# db

Database facade for Ura. Today: SQLite. Same `Db` shape for more drivers later.

```
  your app
     │
     ▼
  Db::create(Driver::SQLITE)
     │
     ▼
  @/sqlite  →  libsqlite3
```

## Install

```
ura install db
```

Pulls `@/sqlite` (and `@/core` / `@/cstd`).

## Open and run SQL

```ura
use "@/db"

db Db = Db::create(Driver::SQLITE)
match db.connect("app.db"):
    case ok(_): db.exec("create table t(x integer)")
db.shutdown()
```

## Query helper

```ura
q Query = {cmd: "select", table: "t", cols: "x"}
match db.execute(q):
    case ok(rows): io::out($"rows={rows.size}\n")
    case fail(e):  io::err(e.chars())
```

## Drivers

| Enum | Status |
|---|---|
| `Driver::SQLITE` | works |
| `Driver::POSTGRES` | reserved |

## See also

- [uranest/sqlite](https://github.com/uranest/sqlite) — raw bindings
- [uranest/booking](https://github.com/uranest/booking)
