# Teacher guide — Module 3: Pull requests (2 periods)

**Goal:** students turn an issue into a branch, the branch into a pull request with a clear description, and update it after feedback. The idea to land: a PR is a **proposal and a conversation about a branch**, not a copy of the code.

**Timing:** Period 1: hook 5 · "Understand it" 15 · paper pull requests 15 · lab steps 1–2 5. Period 2: lab steps 3–6 35 · Parsons 5 · exit ticket 5.
**Materials:** printed or hand-written diffs of a small web-page change (one per pair), sticky notes for review comments; team repos with issues from Module 1; for Tier 1, USB sticks for patch files.

## Before class

- Each team has issues from Module 1.
- Protect `main` on the server (or at least agree "no direct pushes to `main`").
- Optionally add a PR template to each team repo so students see one before writing their own in lab step 6.

## Board drawing (copy this)

```text
 issue #3  ->  branch feature/about-page  ->  commits  ->  PR "Add About page"
                                                          | description: Closes #3,
                                                          |   what changed, how to check
                                                          | review: comments / approve
                                                          v
                                                 merge into main -> issue #3 closes
```

## Common errors

- **"A PR is a new copy of the code."** It points at a branch; pushing more commits to the branch updates the PR. The exit ticket checks this.
- **Huge PRs** with five issues in one. One issue, one PR.
- **Unwanted files in *Files changed*** (editor settings, test files). Check before asking for review; fix with a new commit.
- **Opening a new PR for each fix** instead of pushing to the same branch.
- **Forgetting to delete the branch** and to `git pull` `main` locally after the merge, so the next branch starts from old code.
- **`Closes #N` in the PR title only** on some hosts; put it in the description.

## Fallbacks

- **Tier 1 (no server):** patches. `git format-patch main` writes one `.patch` file per commit; copy to USB; the reviewer reads them (plain text diffs) and writes comments on paper; the maintainer applies with `git am 0001-*.patch`.
- **Tier 0:** the paper pull-request activity for the whole lab, with the teacher as maintainer.

## Differentiation

- **Support:** a printed PR description frame: *Closes # · What I changed · How to check*.
- **Stretch:** a draft PR (extension quest); a PR template for the team; reading an open-source PR with a long review thread.

## Evidence to collect

- One merged PR per student with a description (Closes #N, what, how to check), at least one review comment answered by a new commit, and the issue closed.
- The team's PR template file (lab step 6).

## Answer key

- **Lab 3:** *Files changed* shows the diff between `main` and the branch: only the intended changes should be there.
- **Lab 4:** the new commit appears in the PR's commit list and timeline; resolved comments may be marked *outdated*.
- **Lab 5:** yes, the issue closes on merge because the description says `Closes #N`.
- **Parsons:** create branch → commit → push → open PR → review → merge → delete branch.
- **Exit 1:** links the PR to issue #1 and closes the issue when the PR is merged into the default branch. **2:** so someone reviews it first: catches mistakes, shares knowledge, protects `main`. **3:** False: it points at a branch; no code is copied.
- **Free-resource 2:** we create the branch, commit and push on the command line; Hello World does these on the website. **3:** e.g. no whitespace errors (`git diff --check`), one logical change per commit, a short summary line then a blank line then details. **4:** a link with reasons (clear why, small, how to test, screenshots).

## Extension quest

A draft PR says "not ready to merge, but please look". Useful when you are unsure about the approach, when the change is large, or to let CI run early.
