# db

Database facade for Ura. SQLite and Postgres. Same `Db` shape for more drivers later.

```
  your app
     │
     ▼
  Db::create(Driver::SQLITE)
     │
     ▼
  @/sqlite  →  libsqlite3
  @/postgres → libpq
```

## Install

```
ura install db
```

Pulls `@/sqlite`, `@/postgres` (and `@/core` / `@/cstd`).

## Open and run SQL

```ura
use "@/db"

db Db = Db::create(Driver::SQLITE)
match db.connect("app.db"):
    db.exec("create table t(x integer)")
db.shutdown()
```

Postgres `connect` takes `Login`:

```ura
db Db = Db::create(Driver::POSTGRES)
login Login = {
    host: "127.0.0.1",
    port: 5432,
    user: "ura",
    password: "ura",
    name: "ura"
}
db.connect(login)
```

## Query helper

```ura
q Query = {cmd: "select", table: "t", cols: "x"}
match db.execute(q):
    case ok(rows): io::out($"rows={rows.size}\n")
    case fail(e):  io::err(e.chars())
```

Bound values:

```ura
args Array<String>
args.push("ada")
db.execParams("insert into t(name) values (?)", args)
```

Postgres uses `$1`, `$2`. SQLite uses `?`.


## Drivers

| Enum | Status |
|---|---|
| `Driver::SQLITE` | works |
| `Driver::POSTGRES` | works |

## See also

- [uranest/sqlite](https://github.com/uranest/sqlite) — raw bindings
- [uranest/postgres](https://github.com/uranest/postgres) — raw bindings
- [uranest/booking](https://github.com/uranest/booking)
