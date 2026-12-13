# Teacher guide — Module 7: SQL under version control (2 periods)

**Goal:** students separate the **recipe** (schema and query scripts, which go in Git) from the **dish** (the database file, which is rebuilt from the recipe). They change a table and its queries together in one commit and can rebuild the database at any point in history.

**Timing:** Period 1: hook 5 · "Understand it" 15 · recipe-or-dish sort 10 · lab steps 1–3 10. Period 2: lab steps 4–7 35 · Parsons 5 · exit ticket 5.
**Materials:** five sort cards per pair (the register photo, the column instructions, the monthly questions, the filled-in October register, the phone-number list); lab PCs with each pair's `g09-ward-facts` copy from Module 6; MySQL if the school has it, otherwise SQLite (`sqlite3`) or Python's built-in `sqlite3` module.

## Placement

In the Nepal example, MySQL is taught in Grade 10, not Grade 9. If students have not met SQL, give them the queries and let them run and change one number; the Git skill is the goal.

## Before class

- Check that `sqlite3` runs in Git Bash (Windows: download the SQLite tools and put `sqlite3.exe` on the PATH), or prepare the Python fallback:
  `python -c "import sqlite3; c=sqlite3.connect('ward.db'); c.executescript(open('schema.sql').read()); print(c.execute('SELECT SUM(population) FROM wards').fetchall())"`.
- Confirm `*.db` is in the starter's `.gitignore`. The data is **synthetic** (invented wards).

## Board drawing (copy this)

```text
  schema.sql  +  queries.sql        --run-->     ward.db        --ask-->   answers
  (recipe: text, in Git)                         (dish: binary,
   diff, merge, review                            rebuilt, ignored)
```

## Common errors

- **Committing the `.db` file:** it is binary, large and changes all the time, so Git cannot show a useful diff or merge it. `git rm --cached ward.db` and make sure `*.db` is ignored.
- **"Git can merge two live databases."** No: Git merges text. Teams merge the scripts and rebuild. The exit ticket checks this.
- **Changing the schema but not the `INSERT`s** (lab step 5): `table wards has 5 columns but 4 values were supplied`. Give every row a value.
- **Committing schema and queries separately** so that one commit has a query for a column that does not exist yet. Commit them together.
- **Detached HEAD** in exercise 2: reassure students and make sure they return with `git switch main`.
- **Integer division:** in SQLite, `population / area_km2` is fine because `area_km2` is `REAL`; `population / households` would round down. Use `population * 1.0 / households`.

## Fallbacks

- **No database software:** use the Python `sqlite3` one-liner above, or do lab steps 1, 3 and 6 only (predict by hand, `git status`, `git log -p schema.sql`).
- **No computers:** the sort, then predict the query results by hand from a printout of `schema.sql`; Parsons on paper.
- **No internet:** everything except exercise 4 works offline.

## Differentiation

- **Support:** give the finished query for lab step 4: `SELECT ward_name, population FROM wards WHERE population < 1000;`.
- **Stretch:** the extension quest (migrations); exercise 3 (dumps); a query for average household size.

## Evidence to collect

- One commit that changes `schema.sql` **and** `queries.sql` together, with a "why" message (lab step 5).
- `QUESTIONS.md` with three questions and their SQL (lab step 7).

## Answer key

- **Sort:** recipe: column instructions, monthly questions. Dish: the filled-in October register (rebuilt each month). Private: phone numbers (and the register photo if it shows names).
- **Lab 1–2:** Q1 total population **6210**; Q2 largest ward **Test Ward Four, 2310**.
- **Lab 3:** `ward.db` matches `*.db` in `.gitignore`.
- **Lab 4:** Test Ward One (820), Test Ward Three (990), Test Ward Five (640).
- **Lab 5:** answers depend on the invented areas; check that density = population ÷ area for one ward by hand.
- **Lab 6:** the log shows the commit that added `area_km2` with its diff.
- **Parsons:** edit schema.sql → rebuild the database → run queries → git add → git commit.
- **Exit 1:** text scripts can be diffed, reviewed and merged; the database file is binary, large and changes constantly. **2:** SQL statements that recreate the tables and their data. **3:** False.
- **Free-resource 1:** `git diff HEAD~1 schema.sql` shows the last change; `git restore --source=HEAD~1 schema.sql` brings the old version into the working copy. **2:** the old results lack the density query; the totals are the same. **3:** a dump adds `PRAGMA`/`BEGIN TRANSACTION`/`COMMIT` lines and writes every row as an `INSERT INTO wards VALUES(…)`, without the `DROP TABLE` and comments. **4:** a `DATA.md` with source URL, licence and date accessed.

## Extension quest

Migrations: `001_create_wards.sql`, `002_add_area.sql`. One-line runner: `for f in migrations/*.sql; do sqlite3 ward.db < "$f"; done` (the shell sorts names, so the numbers set the order).
