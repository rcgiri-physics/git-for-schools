# Teacher guide — Module 6: Python under version control (2 periods)

**Goal:** students decide which files belong in a repository, write a `.gitignore`, and use history (`git log -p`) to find the commit that broke a program. The Git skill is the goal; the Python can stay at read, run and modify.

**Timing:** Period 1: hook 5 · "Understand it" 15 · concept sort 10 · lab steps 1–3 10. Period 2: lab steps 4–6 35 · Parsons 5 · exit ticket 5.
**Materials:** 12 printed file-name slips per pair for the concept sort; lab PCs with Python 3 and Git Bash; a copy of `practice-repos/g09-ward-facts` per pair (copy the folder or a bundle); the debug-race bundle for free-resource exercise 5.

## Placement

Python appears in the national Grade 10 textbook in the Nepal example, not Grade 9 (see the warning in the chapter index). If students have not met Python, use only the provided script (read, run, modify one line). Nothing in later Grade 9 modules depends on writing new Python.

## Before class

- Check `python --version` (or `python3`) on every lab PC. On Windows, make sure `python` is on the PATH in Git Bash.
- Copy `practice-repos/g09-ward-facts` to each PC, or make a bundle: `git bundle create ward-facts.bundle --all`.
- **Debug-race repo (exercise 5):** make 10 small commits to `facts.py`; in commit 6 introduce a typo (`ward_nmae`) with an innocent message. Bundle it: `git bundle create debug.bundle --all`.
- Note for lab step 2: running `python facts.py` does **not** create `__pycache__/`; *importing* it does (`python -c "import facts"`). The lesson says so; tell students if they skip ahead.

## Board drawing (copy this)

```text
  commit                ignore (.gitignore)          never (not even ignored on a shared PC)
  facts.py              __pycache__/  *.pyc          .env
  README.md             ward.db                      passwords.txt
  data/wards.csv        .vscode/
  schema.sql  DATA.md   notes-for-me.txt
```

Fill it in with the class after the concept sort, not before.

## Common errors

- **"If the code works, history doesn't matter."** History is how you understand, debug and undo. The exit ticket checks this.
- **`.gitignore` added after the files were committed:** ignoring does not remove tracked files. `git rm --cached <file>` and commit.
- **Committing secrets:** a password committed once stays in history even after deleting the file. Never commit `.env` or password files; if it happens, tell the teacher and change the password.
- **Giant commits** ("changed stuff") make the bad commit hard to find in `git log -p`. One change per commit.
- **`git log -p` seems stuck:** it is in the pager. `q` quits, space scrolls.

## Fallbacks

- **No computers:** the concept sort, then a printed `git log -p` of the debug-race repo; pairs find the bad commit with a pencil.
- **No Python on the PCs:** do the `.gitignore` and `git log -p` parts with any text file; skip running the script.
- **No internet:** everything runs offline. Exercise 2 (github/gitignore) and 4 (GitHub Skills) need internet; print the Python template for exercise 2 in advance.

## Differentiation

- **Support:** give the exact one-line change for lab step 4 (`max` → `min`, and the word "Largest" → "Smallest").
- **Stretch:** `git log -p facts.py` vs `git log -p`; `git restore --source=<good-id> facts.py`; the extension quest; read ahead to `git bisect` (Grade 12).

## Evidence to collect

- The pair's log after lab steps 4–6: a commit with a "why" message, the broken commit, a fix commit that **names** the bad commit, and a merge of `add-average`.
- The concept-sort sheet with reasons for the hard ones.

## Answer key

- **Concept sort:** commit: `facts.py`, `README.md`, `data/wards.csv`, `schema.sql`, `DATA.md`. Ignore: `__pycache__/…`, `ward.db`, `chart.png` (if the script regenerates it), `.vscode/…`, `notes-for-me.txt` (personal). Never: `.env`, `passwords.txt`.
- **Lab 1:** `Largest ward: Test Ward Four (2310 people)`.
- **Lab 2:** `__pycache__/` is listed as ignored (`!!`). It appears only after Python imports the file, because Python creates it then.
- **Lab 3:** without `.gitignore`, `__pycache__/` (and `ward.db`, if present) show as untracked (`??`).
- **Lab 4:** with `min`: `Smallest ward: Test Ward Five (640 people)`.
- **Lab 5:** `NameError: name 'top' is not defined`; `git log -p` shows the commit that renamed the variable on one line only. Fix message, e.g. `Fix NameError introduced in 4f1e2d7`.
- **Lab 6:** the average population of the five wards is 1242.
- **Parsons 1:** edit facts.py → run python → git diff → git add → git commit. **Parsons 2:** program fails → git log -p → find bad commit → fix → commit "Fix … introduced in …".
- **Exit 1:** Python regenerates them; they are not source. **2:** it shows every commit's changes, so you can spot when the bug appeared. **3:** False: history lets you understand, debug and undo.
- **Free-resource 1:** see the Software Carpentry solutions (`results/plots/` style nested ignores; `!` to un-ignore). **2:** e.g. `.venv/` (virtual environments), `*.egg-info/` (packaging metadata), `.pytest_cache/` (test cache). **3:** blank lines and `#` are ignored; standard globs work; `/` at the start stops recursion; `/` at the end means a folder; `!` negates. **5:** the commit that introduced `ward_nmae`.

## Extension quest

A good "How to run" for a Grade 8 student: install Python 3, open a terminal in the folder, type `python facts.py`, expect one line of output. An empty `requirements.txt` says "no extra packages needed".
