<p align="center">
  <img src="https://raw.githubusercontent.com/uranest/core/main/assets/logo.png" width="110" alt="Ura">
</p>

<h1 align="center">db</h1>

<p align="center">
  Database facade for <a href="https://github.com/uranest/ura">ura</a>. SQLite and Postgres.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-0.0.1-2F74E8" alt="version 0.0.1">
</p>

---

Database facade for Ura. SQLite and Postgres. Same `Db` shape for more drivers later.

```
  your app
     │
     ▼
  Db::new(Db::Driver::SQLITE)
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

```
make          # install sqlite and postgres C libraries if they are missing
make check
```

`ura install` installs the Ura package. The C library is installed by `make` in that package folder. If the C library is missing, the package prints the full folder path and the command to copy: `make -C` followed by that path.

## Open and run SQL

```ura
use "@/core"
use "@/db"

fn main() i32:
    db Db = Db::new(Db::Driver::SQLITE)
    match db.open("app.db"):
        case fail(why): io::fatal(why)
        case ok():
    db.exec("create table t(x integer)")
    db.close()
    return 0
```

Postgres `open` takes `Postgres::Login`:

```ura
db Db = Db::new(Db::Driver::POSTGRES)
login Postgres::Login = Postgres::Login::new("127.0.0.1", 5432)
login.account = Postgres::User::new("ura", "", "ura")
login.name = "ura"
match db.open(login):
    case fail(why): io::fatal(why)
    case ok():
```

## Query helper

```ura
q Db::Query = Db::Query::select("t").cols(["x"])
match db.execute(q):
    case ok(rows): io::out($"rows={rows.size}\n")
    case fail(e):  io::err(e.chars())
```

Joins stay on the query as `Db::QueryJoin` rows:

```ura
q Db::Query = Db::Query::select("slots")
    .join("rooms", "rooms.id", "slots.roomId")
    .join("venues", "venues.id", "rooms.venueId")
    .cols(["slots.id", "rooms.name", "venues.name"])
```

Bound values:

```ura
args Array<String>
args.push("ada")
db.execParams("insert into t(name) values (?)", args)
```

Postgres uses `$1`, `$2`. SQLite uses `?`.

## Migrate

Apps inherit `Db::Migrate` and call `add` on each schema or seed step. `add` keeps the first failure in `last`.

```ura
use "@/core"
use "@/db"

struct AppMigrate from Db::Migrate:
    fn createAll() Status:
        if not self.add(Status::ok()):
            return Status::fail(self.last)
        return Status::ok()
```

`db.addUser(user)` takes `Db::User::new(name, role, password)`. Postgres creates the role. SQLite returns that this database has no users.

## Drivers

| Enum | Status |
|---|---|
| `Db::Driver::SQLITE` | works |
| `Db::Driver::POSTGRES` | works |

## See also

- [uranest/sqlite](https://github.com/uranest/sqlite) — raw bindings
- [uranest/postgres](https://github.com/uranest/postgres) — raw bindings

## Used by

This library stays in [uranest](https://github.com/uranest). These apps use it:

- [Atelier](https://github.com/mohammedhrima/ura-booking) — Open studios, held sessions, and notes.

## Ura

- Compiler: [uranest/ura](https://github.com/uranest/ura)
- Site: [uranest.github.io/website](https://uranest.github.io/website)
- Repos: [github.com/uranest](https://github.com/uranest)
