# Teacher guide — Module 5: Real merge conflicts (1 period)

**Goal:** when a PR is blocked by a conflict, the **later** PR's author brings `main` into their branch, resolves locally, checks and pushes, and the PR becomes mergeable again. Merge, not rebase: rebase waits for Grade 11.

**Timing:** hook 5 · "Understand it" 10 · lab 25 · Parsons and exit ticket 5. Plant the two PRs before class, or let each pair create both in the first 5 minutes of the lab.
**Materials:** team repos; two planted PRs that edit the same line of `index.html` (or pairs create them); VS Code with its merge editor (optional).

## Before class

- Plant the conflict: from the same `main`, branch A adds `<a href="about.html">About</a>` and branch B adds `<a href="gallery.html">Gallery</a>` on line 12 of `index.html`. Open both PRs.
- Check that `bash check.sh` (from `practice-repos/g10-school-website/`) runs in the lab.

## Board drawing (copy this)

```text
  main:   c1 -- c2 -- A (PR A merged)
                \
  feature/x:     B          PR B: "This branch has conflicts"

  fix on feature/x:  git fetch origin
                     git merge origin/main      -> conflict in index.html
                     resolve, add, commit, check, push
  main:   c1 -- c2 -- A
                \       \
  feature/x:     B ----- M      PR B: mergeable again
```

## Common errors

- **"Conflicts mean someone did something wrong."** They are normal when people work in parallel. The exit ticket checks this.
- **Resolving on `main`** instead of on the feature branch. `git switch feature/x` first.
- **Merging the stale local `main`** (`git merge main`) instead of `origin/main` after fetching.
- **Keeping only one side** when both links were wanted. Read both sides before choosing.
- **Pushing without checking:** run `bash check.sh` or open the page after resolving.
- **Markers left in the file:** `git grep "<<<<<<<"` before committing.

## Fallbacks

- **Tier 1 (no server):** two local branches plus a shared bundle on USB; the teacher's laptop is the "server". The PR page is replaced by the teacher saying "A is merged".
- **Tier 0:** re-run the Grade 9 paper game, with one version already "merged" in the class folder.
- **Students who struggle with raw markers:** VS Code's merge editor (*Incoming*, *Current*, *Result*).

## Differentiation

- **Support:** give the exact command list (Parsons answer) on a card.
- **Stretch:** the extension quest (`--no-commit`); conflicts in two files; exercise 2 (binary files).

## Evidence to collect

- PR B's commit list shows a merge commit from `origin/main`, the PR is mergeable, and checks pass.
- The PR comment recording the team's decision in lab step 6, and the new team rule (lab step 7).

## Answer key

- **Lab 2:** after A is merged, B shows *This branch has conflicts that must be resolved* and the merge button is disabled.
- **Lab 4:** keep both links in a sensible order, e.g. Home · About · Gallery.
- **Lab 5:** the branch now contains `main`'s latest commit plus a merge commit that resolves the overlap, so merging it into `main` needs no further decisions.
- **Parsons:** fetch → merge origin/main into your branch → resolve → add → commit → push.
- **Exit 1:** the later (second) PR's author. **2:** small PRs, merging `main` into your branch often, telling the team what you are editing, sensible file structure. **3:** False.
- **Free-resource 1:** web editor: quick, no local setup / cannot run checks, harder on big conflicts; local: can test before pushing / needs setup. **2:** Git cannot merge an image; you must choose one version (`git checkout --ours` or `--theirs`) or make a new image. **3:** a stated preference. **4:** level done with merge.

## Extension quest

`git merge --no-commit origin/main` stops before making the merge commit, so you can inspect, test or adjust the combined result first. Useful when the merge succeeds automatically but you suspect it might break something. `git merge --abort` backs out.
