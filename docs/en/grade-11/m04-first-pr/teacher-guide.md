# Teacher guide — Module 4: My first real pull request (2 periods + waiting for review)

**Goal:** every student contributes one small change to a real project (this book, or the class copy of it) from fork to merge, following the project's rules, and handles review gracefully. A closed PR is a learning step, not a failure.

**Timing:** Period 1: hook 5 · "Understand it" 15 · unplugged rehearsal 10 · lab steps 1–2 10. Period 2: lab steps 3–6 35 · Parsons and exit ticket 5. Reviews arrive between lessons: check them at the start of Module 5.
**Materials:** each student's claimed issue from Module 3; paper for the rehearsal; lab PCs with Python and `pip install -r requirements.txt` done; the PR template (`.github/PULL_REQUEST_TEMPLATE.md`).

## Before class (agree this with the maintainers first)

- **Maintainers must respond kindly within a week.** Agree this with the repository maintainers before the lesson, and ask them to use the `student-friendly` label.
- **Tier 2:** set up a class copy of this repository on the LAN Forgejo with yourself as maintainer; merge good PRs there and forward the best ones upstream yourself.
- **Tier 3:** learners 13+ only, with teacher-managed or parent-approved accounts and pseudonymous commit emails (e.g. the host's `noreply` address).
- Install the requirements on the lab PCs before class: it needs internet once.

## Board drawing (copy this)

```text
 upstream (the book) <-- PR (Closes #N) --  your fork  <-- push --  your PC
                                                            fork, clone, add upstream,
                                                            switch -c fix/…, ONE change,
                                                            run checks, commit, push
```

## Common errors

- **"If my PR is closed, I failed."** Maintainers close PRs for many reasons (duplicate, out of scope). Ask what you could do differently. The exit ticket checks this.
- **More than one change in the first PR.** One issue, one small change.
- **Not running the checks** before pushing. `python tools/validate_frontmatter.py` and `python tools/check_links.py` take seconds.
- **Editing on `main` of the fork** instead of a branch. `git switch -c fix/...` first.
- **Arguing with review comments.** Thank, then fix or explain once.
- **Real email in commits.** Check `git config user.email` before the first commit.

## Fallbacks

- **Tier 2 (no internet):** the class copy on the LAN server; the teacher is maintainer.
- **Tier 1:** contribute as a patch: `git format-patch -1`, copy to USB; the teacher applies with `git am` and reviews on paper.
- **Tier 0:** the unplugged rehearsal and a partner check against `CONTRIBUTING.md`, then a printed "review" from the teacher.

## Differentiation

- **Support:** steer these students to the clearest S issues (typo, missing glossary word) and pair them with a partner who has already pushed.
- **Stretch:** the extension quest (a bigger second contribution); review a classmate's PR (exercise 4).

## Evidence to collect

- The PR link, the review conversation and the student's replies, and the CI result.
- The `CONTRIBUTIONS.md` portfolio entry: link, what changed, what was learned. Keep it for Grade 12.

## Answer key

- **Lab 3:** for a one-line text change, both scripts pass (`0 error(s)`, `0 broken`).
- **Parsons:** fork → clone → branch → change → check → commit → push → PR → respond to review.
- **Exit 1:** depends on the PR. **2:** easy to review and merge quickly; you learn the process without getting stuck. **3:** False.
- **Free-resource 2:** keep a PR up to date by merging (or, if the project prefers, rebasing) the latest upstream `main` into the branch and pushing. **3:** possible outcomes: no response, changes requested, PR closed (not accepted), PR merged.

## Extension quest

A bigger second contribution: an exercise answer missing from a teacher guide, a new example, or a reviewed translation. It follows the same flow; it may need the `needs-teacher-review` or `needs-nepali-review` label.
