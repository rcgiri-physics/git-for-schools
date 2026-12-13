# Teacher guide — Module 5: Rebase, stash, revert and rescue (2 periods)

**Goal:** students choose the **safe** tool for each situation: stash to park work, rebase or merge to catch up with `main`, reset or amend for unpushed commits, revert for pushed ones, and reflog to rescue "lost" commits. The golden rule: never rewrite history others already have.

**Timing:** Period 1: hook 5 · "Understand it" 20 · card table 15. Period 2: "See it" 5 · PRIMM lab 30 · Parsons and exit ticket 5.
**Materials:** commit cards, two sticky notes (`main`, `feature`) and a "drawer" (envelope) for the stash, per group; a **throwaway** practice repo on every PC (never a real project).

## Before class

- **Throwaway repos only.** Students create `practice-undo` from scratch in the lab.
- **Protect `main` on the class server** (Forgejo or GitHub branch protection: block force pushes) so nobody can `push --force` to a shared branch.
- Set an easy editor for `git rebase -i` (lab step 5), e.g. `git config --global core.editor nano`.

## Board drawing (copy this: which tool when)

```text
 situation                         safe tool
 interrupted, half-done work   ->  git stash   (later: git stash pop)
 branch behind main            ->  git merge main   or  git rebase main (only if not shared)
 unpushed typo in last commit  ->  git commit --amend   or  git reset --soft HEAD~1
 pushed a bad commit           ->  git revert <id>   (adds a new commit, rewrites nothing)
 "I lost my commits!"          ->  git reflog, then git reset --hard <id> or git branch rescue <id>
```

## Common errors

- **"Reset deletes commits."** It moves a label; the commits stay reachable through the reflog until garbage collection.
- **"Rebase and merge produce identical history."** Rebase makes new commits in a straight line; merge keeps both lines and adds a merge commit. The exit ticket checks this.
- **Rebasing or resetting a pushed, shared branch**, then `push --force`. Teammates' histories no longer match.
- **`git reset --hard` with uncommitted work:** that work is *not* in the reflog. Stash or commit first.
- **Forgetting `git stash pop`**, then thinking the work is gone: `git stash list`.
- **Stuck in a rebase:** `git rebase --abort` returns to before.

## Fallbacks

- **Tier 0:** the card table, including the second-group experiment, is the whole lesson. Add the Parsons matching on paper.
- **One computer:** the teacher runs the throwaway repo on the projector; groups predict each graph with cards first.

## Differentiation

- **Support:** only stash, revert and reflog (the three safe tools); skip interactive rebase.
- **Stretch:** `git rebase -i` (squash, reword), cherry-pick (extension quest), *Pro Git* "Reset Demystified" (exercise 2).

## Evidence to collect

- The student's written predictions next to the actual graphs (lab steps 1–2).
- A rescued commit via reflog (lab step 4) and the "which tool when" cheat sheet (lab step 6).

## Answer key

- **Lab 1–2:** `stash` removes the uncommitted edits from the folder and saves them (graph unchanged, plus a `refs/stash` entry with `--all`); `rebase main` moves `feature`'s 2 commits to after `main`'s newest commit, giving a straight line; `reset --soft HEAD~1` moves the branch label back one commit and leaves that commit's changes staged; `revert HEAD` adds a new commit that undoes the last one.
- **Lab 3:** rebased commits are new objects with new parents, so they have new ids.
- **Lab 4:** `git reflog` shows `HEAD@{1}` (before the reset); `git reset --hard HEAD@{1}` (or the id) restores the commits.
- **Lab 5:** after the soft reset and commit, `git log --oneline` shows one commit where there were three; with `rebase -i`, the two lines changed to `squash` are folded into the first.
- **Parsons:** pushed bad commit → revert; unpushed typo commit → reset or amend; branch behind main → rebase or merge; interrupted → stash.
- **Exit 1:** others already have those commits; moving the label (and force-pushing) breaks their history and can lose their work. **2:** it lists where HEAD has been, so you can find and restore "lost" commits. **3:** False.
- **Free-resource 3:** golden rule: do not rebase commits that exist outside your own repository and that others may have built on. **4:** `-u` also stashes untracked files. **5:** e.g. "I committed to the wrong branch" (reset + switch), "I need to change the last message" (amend), "I did something terribly wrong" (reflog).

## Extension quest

`git cherry-pick <id>` copies one commit onto the current branch as a new commit. Better than merging when you need one fix from a branch that also contains unfinished work (for example, a bug fix to release now while the rest of the feature waits).
