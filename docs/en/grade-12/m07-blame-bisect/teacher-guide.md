# Teacher guide — Module 7: Blame and bisect (2 periods)

**Goal:** students use `git blame` to find the commit and reason behind any line ("who can I ask?"), and `git bisect` to find the commit that introduced a bug by binary search, by hand and with `git bisect run`. The maths link is logarithms: 64 commits need only 6 tests.

**Timing:** Period 1: hook 5 · "Understand it" 20 · guess the number 15. Period 2: PRIMM lab 35 · Parsons and exit ticket 5.
**Materials:** numbered cards 1–64 (or the board) for guess-the-number; on each PC, the demo repo built by `practice-repos/g12-capstone-starter/make-bisect-demo.sh` (12 commits, bug planted in commit 7).

## Before class

- Build the demo repo on each PC (`bash practice-repos/g12-capstone-starter/make-bisect-demo.sh bisect-demo`), or build it once and hand out a bundle (`git bundle create bisect-demo.bundle --all`).
- Run the whole lab once: with the first commit marked good and the last bad, `git bisect run bash check.sh` takes 4 tests and names `Add row 7`.

## Board drawing (copy this)

```text
 commits:  1 2 3 4 5 6 7 8 9 10 11 12
           G . . . . ? . . . .  .  B      test the middle -> half the suspects gone
                     G ? . . .  .  B
                         ? .
 64 commits -> 6 tests   1,000 -> 10   1,000,000 -> 20      (log2 n, rounded up)
```

## Common errors

- **"Blame is for punishing people."** Frame it as "who can I ask, and why did they do this?". The exit ticket checks this.
- **Blame and bisect disagree** in a real project: blame shows the last change to a *line*; a bug can come from a change to another line or file. Discuss it (lab step 5).
- **Marking a commit wrongly** (good as bad) sends bisect the wrong way. `git bisect log` shows the answers; `git bisect reset` and start again.
- **Forgetting `git bisect reset`**: the repo stays in detached HEAD on an old commit.
- **A test script that fails for another reason** misleads `bisect run`. Exit code 0 must mean "good" and 1 "bad" (125 means "skip").

## Fallbacks

- **Tier 0:** guess the number with numbered cards; then a printed history of 16 commits with "test results" hidden under sticky notes, bisected by hand. Exercise 4 (the log₂ table) on paper.
- **One computer:** run bisect on the projector; the class calls out good or bad after each `bash check.sh`.

## Differentiation

- **Support:** run blame and the automatic `git bisect run` only; skip the manual steps.
- **Stretch:** `git blame -C`, `git log -L` (exercises 1–2); the extension quest (`--term-old` / `--term-new`); bisect a new bug in the capstone with a custom test script.

## Evidence to collect

- The number of manual bisect steps and the guilty commit (lab steps 3–5), and the `bisect run` output.
- The test script written for a bug in the student's capstone (lab step 6).

## Answer key

- **Guess the number:** testing in order takes up to 64 questions; testing the middle takes at most 6. For 1,000 commits: 10.
- **Lab 1:** `check.sh` prints `bad row: 7,bad row without a value`. Blame shows the line `7,bad row without a value` came from the commit `Add row 7` by `Teacher`.
- **Lab 2:** about 4 tests (⌈log₂ 11⌉ = 4).
- **Lab 4–5:** 4 tests; the first bad commit is `Add row 7`, which matches blame here.
- **Lab 6:** `git bisect run bash check.sh` runs the tests itself and prints `<id> is the first bad commit`.
- **Parsons:** start → mark bad → mark good → test → answer → repeat → reset.
- **Exit 1:** 6 (log₂ 64 = 6). **2:** for each line, the last commit that changed it, its author and date. **3:** False: it finds context and the person to ask.
- **Free-resource 2:** in the demo repo, `git log -S "bad row" --oneline -- check.sh` shows the first commit (`Add check script and first row`), because `check.sh` was copied in at the start. **4:** 8 → 3, 50 → 6, 100 → 7, 1,000 → 10, 1,000,000 → 20.

## Extension quest

`git bisect start --term-old=without --term-new=with`, then mark commits with `git bisect with` / `git bisect without`. Bisect finds the first commit *with* the feature.
