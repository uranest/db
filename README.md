# db

Database facade for Ura. Today: SQLite. Same `Db` shape for more drivers later.

```
  your app
     │
     ▼
  Db::create(Driver::SQLITE)
     │
     ▼
