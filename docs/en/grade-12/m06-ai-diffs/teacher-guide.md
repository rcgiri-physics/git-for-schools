# Teacher guide — Module 6: Reviewing AI-generated changes (2 periods)

**Goal:** students review AI-generated diffs with a specific checklist, keep AI-assisted work in small commits they can explain line by line, and write a class AI-use policy. Golden rule: **never commit what you cannot explain**, because your name is on the commit. No AI tool is required.

**Timing:** Period 1: hook 5 · "Understand it" 20 · spot the defect 15. Period 2: "See it" 5 · PRIMM lab 30 · Parsons and exit ticket 5.
**Materials:** the three prepared diffs (below), printed and as patch files; the AI-diff checklist from the lesson; each team's capstone repo from `practice-repos/g12-capstone-starter`.

## Policy

School and national guidance set the policy; this lesson does not need any specific AI tool. Offline classes use the pre-made diffs. Remind students: never paste student data or secrets into an online tool.

## Before class: make the three diffs on the capstone starter

1. **Correct:** adds a row-count check with a clear message, e.g. `[ "$(tail -n +2 "$f" | wc -l)" -ge 3 ] || { echo "too few rows"; exit 1; }`.
2. **Invented function:** a Python change that calls `csv.read_clean()`, which does not exist in the standard library.
3. **Deleted check:** the *See it* diff (header check deleted, row check no longer exits, `tr -d '\r'` removed).

Make each on a branch and save it with `git diff main > diffN.patch`, so students can `git apply diffN.patch`.

## Board drawing (copy this)

```text
 read EVERY line, especially the "-" lines:  why was it removed?
 invented API?  unrelated edits?  weakened checks?  plausible but wrong?
 security?  licence?  private data sent away?  outdated?
 -> can I explain every line aloud?  no -> don't commit
```

## Common errors

- **"If tests pass, the AI change is fine."** Tests may have been weakened, or may not cover the change. The exit ticket checks this.
- **Reading only the `+` lines.** Deleted checks hide in the `-` lines.
- **Accepting a 200-line diff** for a 5-line request. Ask for a smaller change; `git diff --stat` shows the size.
- **Commit messages written by the tool** ("Updated code to improve functionality"). Write your own from the diff.
- **Trusting confident names.** Look the function up in the real documentation.

## Fallbacks

- **Tier 0:** printed diffs only; the "spot the defect" activity is the whole lab, plus exercise 4 on paper.
- **No AI tool available:** a peer plays the "assistant" in lab step 5, writing a small diff on paper.

## Differentiation

- **Support:** give the checklist with the defect type already named for diff 3; students find the lines.
- **Stretch:** the extension quest (`git log -S`); compare two open-source AI policies (exercise 3); write the bad input for diff 3.

## Evidence to collect

- The checklist for each diff with every line marked ✓/?/✗ and a one-sentence explanation of each defect.
- The class AI-use policy in the capstone `CONTRIBUTING.md`.

## Answer key

- **Lab 2:** diff 1 correct; diff 2 invented API; diff 3 weakened checks.
- **Lab 3:** diff 1: `bash check.sh` passes. Diff 2: `AttributeError: module 'csv' has no attribute 'read_clean'`. Diff 3: `bash check.sh` still prints `g12 ok`.
- **Lab 4:** diff 2: the `csv` module documentation lists `reader`, `writer`, `DictReader`, `DictWriter` and others, but no `read_clean`. Diff 3: add a row `7,bad row without a value` (or a wrong header): the old check fails, the new one passes.
- **Parsons:** ask for a small change → read the whole diff → run checks → explain it aloud → commit in your own words.
- **Exit 1:** never commit what you cannot explain. **2:** any two from the lesson's table (invented API, unrelated edits, weakened checks, wrong but plausible logic, security issues, licence problems, private data sent away, outdated practice). **3:** False.
- **Free-resource 2:** maintainers' time is limited; large unreviewed AI PRs cost them more than they give. **3:** policies range from "disclose AI use" to "AI-generated contributions not accepted". **4:** messages that say what changed and why, in the student's words.

## Extension quest

`git log -S "functionName" --oneline` lists commits that added or removed that name; the oldest one introduced it. `git show <id> --stat` shows whether a test file changed in the same commit.
