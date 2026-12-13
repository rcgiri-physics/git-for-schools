# Teacher guide — Module 3: Branches (2 periods)

**Goal:** a firm picture of a branch as a **movable label on a commit**, and HEAD as "the branch I am on". If students leave thinking a branch is a copy of the folder, every later module (merge, pull requests, rebase) gets harder.

**Timing:** Period 1: hook 5 · "Understand it" with the board diagrams 15 · sticky-note model 15 · Learn Git Branching `intro2` 5. Period 2: PRIMM lab 30 · Parsons 5 · exit ticket 5.
**Materials:** history cards (from Grade 8 or new), sticky notes in two colours, one coin per pair for HEAD; lab PCs with Git Bash and each pair's `ward-facts` repo from Module 2; Learn Git Branching self-hosted on the lab server (or online); projector.

## Before class

- Check that Learn Git Branching opens in the lab (see `offline/usb-kit/build-learngitbranching.sh` for the self-hosted copy).
- Every pair needs a repo with at least two commits on `main` (Module 2, lab steps 1–7). Keep a spare one ready: `practice-repos/g09-ward-facts/` works.

## Board drawing (copy this)

```text
                    c4   [add-verse]
                   /
  c1 <-- c2 <-- c3
                   \
                    c5   [main]  <-- HEAD
```

Draw it in stages: first the straight line with `[main]`, then a second label on `c3`, then `c4`, then switch and `c5`. Move a magnet or a drawn arrow for HEAD each time.

## Common errors

- **"A branch is a full copy of the folder."** No: it is a label (a tiny file holding one commit id), which is why branches are cheap. The exit ticket checks this.
- **"The branch is the commits after the split."** The branch is the label on one commit; the commits belong to the graph and can be reached from several labels.
- **"My file vanished!"** after switching. It lives in the other branch's commits; switch back and it returns.
- **Committing on the wrong branch** because they forgot to switch. Teach: read the prompt or `git status` before every commit.
- **Git refuses to switch** with uncommitted changes. That is Git protecting their work: commit or undo first.
- **Detached HEAD** after `git switch <commit-id>` or Learn Git Branching `rampup1`: `git switch main` gets out; Grade 12 explains it.

## Fallbacks

- **No computers (Tier 0):** run the sticky-note model for the whole lab, then free-resource exercise 5 (paper quiz) as the practical. Draw four graphs on the board for it.
- **One computer:** run Visualizing Git (exercise 2) or Learn Git Branching on the projector; pairs call out commands and move their own sticky notes in step.
- **Old Git** without `git switch`: use `git checkout <name>` and `git checkout -b <name>`.

## Differentiation

- **Support:** keep the sticky-note model on the desk during the lab and make students move the notes before typing each command.
- **Stretch:** the extension quest (`.git/HEAD`), Learn Git Branching `rampup1`, and "how many labels can point at one commit?" (any number).

## Evidence to collect

- Lab step 6: the sticky-note drawing next to `git log --oneline --graph --all`. They should match exactly, including where HEAD is.
- Exit tickets: answer 1 must mention a label or pointer, not a copy.

## Answer key

- **Sticky notes step 6:** the working copy is the sheet of the card that the HEAD branch points to.
- **Lab 1:** `* main`. **2:** the graph shows both `main` and `add-verse` on the same commit, with `HEAD -> add-verse`.
- **Lab 3:** the new file is not in the folder on `main`, because it exists only in `add-verse`'s commits; switching back brings it back.
- **Lab 4:** either Git refuses (`Your local changes … would be overwritten`) or, if the edited file is the same on both branches, it carries the uncommitted change across. Both are correct; discuss why.
- **Lab 6:** three labels (`main`, `add-verse`, `fix-spelling`), HEAD on the branch last switched to, history forking at the last shared commit.
- **Parsons:** `git switch -c <name>` → edit → `git add` → `git commit` → `git switch main`.
- **Exit 1:** a movable label (pointer) on a commit. **2:** the file exists only in the other branch's commits; the folder shows the current branch's snapshot. **3:** False.
- **Free-resource 1–3:** drawings should show labels moving only on the branch HEAD is on; in *Pro Git* §3.1, `testing` and `master` are labels on commits and HEAD points at one of them. **4:** levels completed. **5:** for each graph, HEAD is wherever the HEAD arrow points, and the folder shows that commit's snapshot.

## Extension quest

`.git/HEAD` contains `ref: refs/heads/main` (or the current branch); `.git/refs/heads/main` contains a 40-character commit id. A branch really is a tiny file with a commit id. If the file is missing, branches may be in `.git/packed-refs`.
