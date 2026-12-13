# Teacher guide — Module 2: status/add/commit/log on the CLI (2 periods)

**Goal:** students redo the Grade 8 cycle by typing it, and can say at any moment which of the three places (working copy, staging area, history) a change is in. `git status` becomes a habit between every step.

**Timing:** Period 1: hook 5 · "Understand it" 15 · "See it" live on the projector 10 · concept warm-up 10. Period 2: PRIMM lab 35 · Parsons 5 · exit ticket 5. Lab steps 7–8 can be homework.
**Materials:** paper slips (one per file) and a desk sheet with three boxes labelled *working copy*, *staging area*, *history*; lab PCs with Git Bash; projector; printed predict-the-status worksheet (below) for free-resource exercise 4.

## Before class

- On every lab PC, set identity with **pseudonyms**, not real names or real emails (see [teacher setup](../../teachers/setup.md)): `git config --global user.name "Student 07"`, `git config --global user.email "s07@example.invalid"`.
- Also set `git config --global init.defaultBranch main` and an easy editor (for example `git config --global core.editor nano`, or VS Code with `"code --wait"`), so a forgotten `-m` does not drop students into Vim.
- Check that nobody's home folder is already a repository (`git -C ~ status` should say *not a git repository*).

## Board drawing (copy this)

```text
  working copy  --git add-->  staging area  --git commit-->  history
       ^                                                       |
       +------------------ git restore (Grade 8) --------------+
```

Under it write the three questions: `git status` = *where is every change?* · `git diff` = *what have I changed but not staged?* · `git diff --staged` = *what will my next commit contain?*

## Common errors

- **Committing from the wrong folder** (`fatal: not a git repository`): `pwd` first, always.
- **Forgetting the quotes:** `git commit -m Add README` → `pathspec 'README' did not match`. The message is one argument, so it needs quotes.
- **Vim opens** because `-m` was forgotten: `:q!` then Enter, and retype with `-m`. Set an easier editor before class.
- **"`git add` saved it."** No: `add` only puts the change in the box; `commit` makes history. The exit ticket checks this.
- **`git add .` grabs everything**, including junk files. Check `git status` first; unstage with `git restore --staged <file>`.
- **`git init` in the home folder** makes the whole home a repository. Teacher removes only that `.git` folder, carefully.

## Fallbacks

- **No computers:** run the concept warm-up for longer, then the predict-the-status worksheet and both Parsons sets on paper. The card drawing from lab step 8 works on paper too.
- **One computer:** the teacher types; before each Enter, pairs hold up the box (working / staging / history) where they think each file now is.
- **No internet:** everything in the lab is offline. Free-resource exercises 1–2 can be printed in advance (Software Carpentry is CC BY).

## Differentiation

- **Support:** a printed command card with the cycle in order, and the status codes `??`, `A`, `M`. Let these students use VS Code's Source Control panel next to the terminal to see the same states.
- **Stretch:** `git status -s` codes in both columns (`MM`); `git log --stat`, `git show HEAD`; the alias in the extension quest.

## Evidence to collect

- The history drawn as cards (lab step 8) next to the output of `git log --oneline --graph`: they should match.
- Three commit messages that say what and why (lab step 7).
- The worksheet and exit tickets.

## Predict-the-status worksheet (free-resource exercise 4)

For each situation, students write what `git status -s` prints.

| # | Situation | Answer |
|---|---|---|
| 1 | new file `a.txt`, not added | `?? a.txt` |
| 2 | new file `a.txt`, added | `A  a.txt` |
| 3 | committed file `a.txt` edited | ` M a.txt` |
| 4 | edited and added | `M  a.txt` |
| 5 | added, then edited again | `MM a.txt` |
| 6 | nothing changed since the last commit | (no output) |
| 7 | committed file deleted with `rm` | ` D a.txt` |
| 8 | two new files, only `a.txt` added | `A  a.txt` and `?? b.txt` |

The left column is the staging area, the right column the working copy.

## Answer key

- **Lab 1:** `On branch main`, `No commits yet`, `nothing to commit`. **2:** README is *untracked*. **3:** *Changes to be committed: new file: README.md*. **4:** one line, e.g. `1a2b3c4 (HEAD -> main) Add README`.
- **Lab 5:** after `git add`, the working copy equals the staging area, so `git diff` is empty; `git diff --staged` now shows the change.
- **Lab 6:** README appears twice: the first edit is staged, the second edit is only in the working copy.
- **Parsons 1:** `git init` → create a file → `git add` → `git commit` → `git log`. **Parsons 2:** edit file → `git diff` → `git add` → `git diff --staged` → `git commit -m "…"` → `git status` (clean).
- **Exit 1:** which branch you are on, what is staged, what is modified but not staged, what is untracked. **2:** `git diff` shows unstaged changes; `git diff --staged` shows what the next commit will contain. **3:** False: `add` only puts it in the box; `commit` makes history.
- **Free-resource 1:** a repository should not be created inside another repository; a good message is short, says what changed and starts with a verb. **2:** `??` untracked, `A` added (new and staged), `M` modified. **3:** a history of about ten commits with pseudonym author. **5:** the global setting is in `~/.gitconfig` (on Windows, `C:/Users/<name>/.gitconfig`).

## Extension quest

`git lg` prints the same graph as `git log --oneline --graph --all`. The alias is stored in `~/.gitconfig` under `[alias]`.
