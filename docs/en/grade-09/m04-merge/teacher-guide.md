# Teacher guide — Module 4: Merge and the merge-conflict game (2 periods)

**Goal:** students can merge a branch, tell a fast-forward from a merge commit, and resolve a one-line conflict **calmly**. The emotional goal matters as much as the technical one: a conflict is Git asking a human for a decision, not an error.

**Timing:** Period 1: hook 5 · "Understand it" 15 · paper merge-conflict game 20. Period 2: "See it" live on the projector 5 · PRIMM lab 25 · Parsons 5 · exit ticket 5.
**Materials:** a printed 5-line poem per pair (the common ancestor) plus two copies to edit, two pen colours per pair; the 6 conflict cards for free-resource exercise 5 (below); lab PCs with each pair's repo and branches from Module 3; projector.

## Before class

- Rehearse the conflict demo once on the projector PC so you can do it slowly and think aloud.
- Make sure every pair has `poem.txt` committed on `main` and the `add-verse` / `fix-spelling` branches from Module 3. A spare repo is fine.
- Set an easy editor (or teach `git commit --no-edit`) so the merge message does not trap students in Vim.

## Board drawing (copy this)

```text
 fast-forward                         merge commit (two parents)

 c1 -- c2 [main]                            c3 ----.
         \                                 /        \
          c3 [add-verse]          c1 -- c2           m [main]
                                           \        /
 after: main slides to c3                   c4 ----'
```

Then write the three markers one under the other: `<<<<<<< HEAD` (yours) · `=======` (divider) · `>>>>>>> branch` (theirs). Leave them up for the lab.

## Common errors

- **Panic.** Normalise conflicts before anyone meets one: make one on purpose in front of the class and resolve it slowly. Tell students `git merge --abort` puts everything back.
- **Leaving markers in the file** and committing. Search with `git grep "<<<<<<<"`, fix, commit again.
- **Merging in the wrong direction.** You merge *into the branch you are on*: check `git status` first.
- **Vim opens for the merge message:** `:wq` to accept, or `git commit --no-edit`.
- **"Git deleted my line."** It is still in the branch's commit: `git show fix-spelling:poem.txt`.
- **VS Code buttons** (*Accept Current / Accept Incoming / Accept Both*) are fine to use, but students must still be able to read the raw markers.

## Fallbacks

- **No computers (Tier 0):** the paper game, then the conflict cards (exercise 5) as the practical.
- **One computer:** the teacher creates and resolves the conflict on the projector; pairs write the resolved line on paper first and vote.
- **No internet:** everything except GitHub Skills (exercise 4) works offline.

## Conflict cards (free-resource exercise 5)

| # | Edit on branch A | Edit on branch B | Answer |
|---|---|---|---|
| 1 | changes line 3 | changes line 3 differently | conflict |
| 2 | changes line 1 | changes line 5 | merge commit, no conflict |
| 3 | adds a commit | no new commits on B since the split | fast-forward |
| 4 | adds a line at the end | edits line 1 | no conflict |
| 5 | adds a line at the end | adds a *different* line at the end | conflict (same place) |
| 6 | renames the file | edits the file | usually no conflict (Git detects renames) |

## Differentiation

- **Support:** give the Parsons strips for resolving a conflict as a checklist to keep beside the keyboard.
- **Stretch:** a conflict in two places in one file; `git log --first-parent` (extension quest); `git merge --abort` halfway through and check `git status`.

## Evidence to collect

- The resolved `poem.txt` (no markers) and `git log --oneline --graph` showing a merge commit with two parents (lab steps 4–5).
- The pair's team rule from lab step 7. Keep it: they need it in Module 8.

## Answer key

- **Paper game:** lines changed by only one partner are taken automatically; line 3 is written with markers, then resolved by the pair.
- **Lab 1:** new lines on `add-verse` and no new commits on `main` → no conflict, fast-forward. **2:** fast-forward: no new commit and the graph stays a straight line; a merge commit shows two lines joining.
- **Lab 3:** predict a conflict, because both branches changed line 2. **4:** `git status` lists `both modified: poem.txt`.
- **Lab 5:** the merge commit has two parents. **6:** different lines → automatic merge commit; after `--abort`, `git status` shows the state before the merge.
- **Parsons:** `git merge` → open the file → edit and remove markers → `git add` → `git commit`.
- **Exit 1:** when both branches changed the same lines (or one deleted a file the other changed). **2:** start of the current branch's side / divider / end of the incoming branch's side. **3:** False: both versions are kept until you decide.
- **Free-resource 1:** goal graph with a merge commit. **2:** a resolved file and a log with a merge commit. **3:** the common ancestor is the last commit both branches share. **4:** course completed (13+, internet).

## Extension quest

`git log --first-parent --oneline` hides the commits that came in from merged branches and shows only the main line, one entry per merge. Teams like it as a short summary of what landed on `main`.
