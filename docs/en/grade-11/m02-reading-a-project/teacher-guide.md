# Teacher guide — Module 2: Reading an unfamiliar project (1 period)

**Goal:** in 30 minutes, students can open an unfamiliar repository and say what it is, how to run it, how to contribute and what is being worked on. They read the "notice board" (README, CONTRIBUTING, licence, issues, log) before touching anything.

**Timing:** hook 5 · "Understand it" 10 · lab 30 · Parsons and exit ticket 5. Use the notice-board hunt instead of the lab if computers are limited.
**Materials:** a clone of this book's repository on each PC (or a bundle on USB), or a teacher-vetted partner project; the 8-question worksheet; for Tier 0, printouts of `README.md`, `CONTRIBUTING.md` and the first page of `git log --oneline`.

## Before class

- **Students under 18 should contribute only to projects you have vetted** (this repository and consenting partners).
- Make a bundle of this repository for Tier 1: `git bundle create git-for-schools.bundle --all`.
- Check the worksheet answers against the current version of the repository (they can change).

## Board drawing (copy this)

```text
 30-minute strategy
  1 README         what is it? how do I run it?
  2 CONTRIBUTING   how do I help? what checks must pass?
  3 LICENSE        may I reuse it?
  4 issues/labels  what is being worked on? where are easy tasks?
  5 git log        how do maintainers write? what changed last?
```

## Common errors

- **"Just send a PR without reading anything."** Read the rules first. The exit ticket checks this.
- **Reading the code first** and getting lost. Notice board first, code last.
- **Missing the second licence file:** this repo has one licence for content (`LICENSE-CONTENT.md`) and one for code (`LICENSE`).
- **`git grep` in the wrong folder** returns nothing. Run it from the repo root.

## Fallbacks

- **Tier 0:** the notice-board hunt with printouts, as a team race.
- **Tier 1:** clone from the bundle; everything except the issues list works offline (print the labels list from `CONTRIBUTING.md`).

## Differentiation

- **Support:** let these students answer questions 1–4 only, with the file name for each given.
- **Stretch:** exercise 3 (`git log -S`), the extension quest (folder map), and the same worksheet for a second project (exercise 4).

## Evidence to collect

- The completed worksheet and the 5-line "how to contribute" summary (lab step 5).

## Answer key (this repository; check before class)

- **Worksheet:** 1. a free, open, offline-first Git and version-control curriculum for schools, Grades 8–12. 2. `pip install -r requirements.txt`, then `mkdocs serve`. 3. lessons CC BY 4.0, code MIT. 4. `good-first-issue` (and `student-friendly`). 5. `python tools/validate_frontmatter.py` and `mkdocs build --strict`. 6. two approvals, one of them a teacher. 7. `needs-nepali-review`. 8. read it from `git log -1`.
- **Lab 2:** `CONTRIBUTING.md` says open an issue (or pick a `good-first-issue`), then a branch and a PR; a small typo fix still goes through a PR.
- **Lab 4:** `git grep -l bisect -- docs/en` lists lessons including Grade 11 modules 2, 6 and 8, the Grade 9 Module 6 lesson, the glossary and several book chapters (the exact list changes as the book grows).
- **Parsons:** read README → read CONTRIBUTING → check issues → build/run → ask.
- **Exit 1:** `CONTRIBUTING.md`. **2:** issues labelled `good-first-issue` / `student-friendly`. **3:** False: read the rules first.
- **Free-resource 3:** `git grep -n word` shows file and line numbers; `git log -S "word"` lists commits that added or removed that word.

## Extension quest

A folder map like Grade 9 Module 1, e.g. `docs/` lessons and book chapters · `practice-repos/` starter repos · `assessments/` item banks · `offline/` USB and LAN kits · `tools/` checks and the book builder · `alignment/` curriculum mappings · `research/` sources and decisions · `book/` PDF settings.
